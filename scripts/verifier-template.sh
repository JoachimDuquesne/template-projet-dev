#!/usr/bin/env bash
# Vérifie la cohérence du template : agents, skills, réglages.
# Usage : scripts/verifier-template.sh   (depuis la racine du dépôt)
# Code de sortie : 0 = OK, 1 = erreur(s). Les avertissements ne bloquent pas.
# Prérequis : python3 et PyYAML (pip install pyyaml).
set -euo pipefail
cd "$(dirname "$0")/.."

python3 - <<'PY'
import glob, json, re, sys

try:
    import yaml
except ImportError:
    print("ERREUR : PyYAML manquant. Installe-le : pip install pyyaml")
    sys.exit(1)

erreurs, avertissements = [], []
def err(f, m): erreurs.append(f"{f} : {m}")
def avert(f, m): avertissements.append(f"{f} : {m}")

def lire(f):
    """Retourne (frontmatter dict, corps) ou (None, None) si invalide."""
    t = open(f, encoding="utf-8").read()
    m = re.match(r"^---\n(.*?)\n---\n(.*)$", t, re.S)
    if not m:
        err(f, "frontmatter absent ou mal délimité (---)")
        return None, None
    try:
        d = yaml.safe_load(m.group(1)) or {}
    except yaml.YAMLError as e:
        err(f, f"YAML invalide : {e}")
        return None, None
    if not isinstance(d, dict):
        err(f, "frontmatter n'est pas un dictionnaire")
        return None, None
    return d, m.group(2)

def outils(d):
    t = d.get("tools")
    if t is None:
        return None
    if isinstance(t, str):
        return [x.strip() for x in t.split(",") if x.strip()]
    return [str(x).strip() for x in t]

MODELES = {"sonnet", "opus", "haiku", "fable", "inherit"}
COULEURS = {"red", "blue", "green", "yellow", "purple", "orange", "pink", "cyan"}
ECRITURE = {"Write", "Edit"}
ORCHESTRATEUR = "chef-de-projet"
CONSIGNE_ECRIRE = re.compile(
    r"(?i)\b(tu écris|écris (dans|le fichier)|rends `?docs/|crée le fichier)")

# --- Agents ---------------------------------------------------------------
noms = {}
mcp_json = {}
try:
    mcp_json = json.load(open(".mcp.json", encoding="utf-8")).get("mcpServers", {})
except FileNotFoundError:
    pass
except json.JSONDecodeError as e:
    err(".mcp.json", f"JSON invalide : {e}")

agents = sorted(glob.glob(".claude/agents/*.md"))
if not agents:
    err(".claude/agents", "aucun agent trouvé")

for f in agents:
    d, corps = lire(f)
    if d is None:
        continue
    nom = d.get("name")
    if not nom:
        err(f, "champ 'name' manquant")
    elif ":" in str(nom):
        err(f, "'name' ne doit pas contenir ':'")
    elif nom in noms:
        err(f, f"'name' en double avec {noms[nom]}")
    else:
        noms[nom] = f
    if not d.get("description"):
        err(f, "champ 'description' manquant")

    t = outils(d)
    if t is None:
        err(f, "liste 'tools' absente : l'agent hériterait de tous les outils, Agent compris (#10)")
        t = []
    if "Agent" in t and nom != ORCHESTRATEUR:
        err(f, "'Agent' dans tools : seul le chef de projet délègue (#10)")

    modele = d.get("model")
    if modele is None:
        avert(f, "pas de 'model' : choix automatique par Claude Code")
    elif modele not in MODELES and not str(modele).startswith("claude-"):
        err(f, f"modèle inconnu : {modele}")

    if d.get("color") and d["color"] not in COULEURS:
        err(f, f"couleur inconnue : {d['color']}")

    if nom != ORCHESTRATEUR:
        mt = d.get("maxTurns")
        if not isinstance(mt, int) or mt <= 0:
            err(f, "'maxTurns' absent ou invalide (P1-4)")
        if "format commun" not in corps:
            err(f, "pas de renvoi au format de compte rendu commun (P1-7)")
        if not (ECRITURE & set(t)) and CONSIGNE_ECRIRE.search(corps):
            err(f, "agent sans Write/Edit avec une consigne d'écrire un fichier (P0-1)")

    # MCP : chaque serveur cité doit exister dans .mcp.json
    for s in d.get("mcpServers") or []:
        nom_s = s if isinstance(s, str) else next(iter(s), None)
        if isinstance(s, str) and nom_s not in mcp_json:
            err(f, f"serveur MCP '{nom_s}' absent de .mcp.json")
    for o in t:
        m = re.match(r"mcp__([^_]+(?:_[^_]+)*)__", o)
        if m and m.group(1) not in mcp_json:
            avert(f, f"outil {o} : serveur '{m.group(1)}' absent de .mcp.json")

    # Vérification de doc demandée sans moyen de vérifier
    if re.search(r"(?i)vérifie la doc", corps) and not (
            {"WebSearch", "WebFetch"} & set(t) or any(o.startswith("mcp__") for o in t)):
        err(f, "consigne de vérifier la doc sans WebSearch/WebFetch/MCP (P0-3)")

if ORCHESTRATEUR not in noms:
    err(".claude/agents", f"agent '{ORCHESTRATEUR}' introuvable")

# --- Modèle d'agent ---------------------------------------------------------
if glob.glob(".claude/modeles/agent.md"):
    d, _ = lire(".claude/modeles/agent.md")
    if d is not None and outils(d) is None:
        err(".claude/modeles/agent.md", "le modèle doit avoir une liste 'tools'")

# --- Skills -----------------------------------------------------------------
for f in sorted(glob.glob(".claude/skills/*/SKILL.md")):
    d, _ = lire(f)
    if d is None:
        continue
    for champ in ("name", "description"):
        if not d.get(champ):
            err(f, f"champ '{champ}' manquant")
    dossier = f.split("/")[-2]
    if d.get("name") and d["name"] != dossier:
        avert(f, f"'name' ({d['name']}) différent du dossier ({dossier})")

# --- Réglages ---------------------------------------------------------------
try:
    s = json.load(open(".claude/settings.json", encoding="utf-8"))
    if s.get("agent") and s["agent"] not in noms:
        err(".claude/settings.json", f"agent par défaut '{s['agent']}' introuvable")
    p = s.get("permissions", {})
    for liste in ("allow", "ask", "deny"):
        for r in p.get(liste, []):
            if r.startswith("Write("):
                err(".claude/settings.json", f"règle {r} : utiliser Edit(...), Write(...) n'est pas une règle valide")
    if not s.get("sandbox", {}).get("enabled"):
        avert(".claude/settings.json", "bac à sable désactivé")
except FileNotFoundError:
    err(".claude/settings.json", "fichier absent")
except json.JSONDecodeError as e:
    err(".claude/settings.json", f"JSON invalide : {e}")

# --- Fichiers obligatoires --------------------------------------------------
for f in ["CLAUDE.md", ".claude/modeles/delegation.md", "etat/journal.md",
          "etat/backlog.md", "etat/registre-agents.md"]:
    if not glob.glob(f):
        err(f, "fichier obligatoire absent")
if re.search(r"(?i)tu es le chef de projet", open("CLAUDE.md", encoding="utf-8").read()):
    err("CLAUDE.md", "contient le rôle du chef de projet : il doit rester dans son agent (P0-2)")

# --- Rapport ----------------------------------------------------------------
print(f"Agents : {len(noms)}  |  Skills : {len(glob.glob('.claude/skills/*/SKILL.md'))}")
for a in avertissements:
    print(f"AVERTISSEMENT  {a}")
for e in erreurs:
    print(f"ERREUR         {e}")
if erreurs:
    print(f"\nÉCHEC : {len(erreurs)} erreur(s).")
    sys.exit(1)
print("\nOK : template cohérent.")
PY
