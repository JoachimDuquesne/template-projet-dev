# Template de projet — chef de projet + agents (Claude Code)

## Nouveau projet
1. Crée un dépôt à partir de ce template, puis clone-le.
2. Dépose la demande du client dans `docs/00-brief/`.
3. Lance `claude` à la racine du projet (connexion avec ton compte claude.ai).
4. Tape `/demarrage`.

Pour un premier essai du template : voir `exemples/README.md`.

## Commandes
- `/demarrage` : lance l'analyse du besoin.
- `/statut` : état du projet en dix lignes.
- `/reprise` : reprend le projet en début de session (journal, backlog,
  dernière revue, prochaine action). Le chef de projet le fait aussi seul.
- `/jalon G1…G5` : prépare une validation (revue Fable pour G3 et G4).
  Le chef de projet applique aussi cette procédure seul, à chaque fin de
  phase : la commande est un raccourci.
- `/cloture` : bilan et améliorations du template.

## Principes
- La session principale prend le rôle `chef-de-projet`
  (`.claude/agents/chef-de-projet.md`, réglage `"agent"` de
  `.claude/settings.json`). Il délègue, relit et tient `etat/`.
- `CLAUDE.md` contient seulement les règles communes : tous les agents le lisent.
- Jalons G1 à G5 validés par toi. Revue Fable avant réalisation (G3) et
  avant production (G4).
- Toute action irréversible demande ton feu vert.
- Agents créés à la volée : tracés dans `etat/registre-agents.md`.
  `/cloture` propose ceux qui méritent d'entrer dans le template.

## Vérification du template
- `scripts/verifier-template.sh` contrôle la cohérence : YAML des agents et
  skills, noms uniques, `tools` toujours explicite (jamais `Agent` hors chef
  de projet), `maxTurns`, renvoi au format de compte rendu, agent en lecture
  seule sans consigne d'écrire, serveurs MCP présents dans `.mcp.json`,
  `settings.json` valide.
- Prérequis : `python3` et PyYAML (`pip install pyyaml`).
- Lancé automatiquement par GitHub Actions à chaque push et pull request
  (`.github/workflows/verif.yml`).
- À lancer aussi après la création d'un agent à la volée.

## Serveurs MCP
- `.mcp.json` (racine) déclare les serveurs MCP du projet. Livré avec
  Context7 seulement (doc des bibliothèques), sans clé.
- Clé Context7 (facultative, quota plus élevé) : ajoute
  `"headers": {"Authorization": "Bearer ${CONTEXT7_API_KEY}"}` et définis
  la variable `CONTEXT7_API_KEY` hors du dépôt.
- Au premier lancement, Claude Code demande d'approuver les serveurs de
  `.mcp.json`.
- `architecte`, `developpeur` et `ops-infra` ont Context7 (`mcpServers` et
  `mcp__context7__*` dans `tools`).

### Ajouter n8n ou Zapier
1. Récupère l'URL du serveur MCP dans n8n ou dans Zapier (non fournie ici :
   elle dépend de ton instance ou de ton compte).
2. Ajoute une entrée dans `.mcp.json`, nommée `n8n` ou `zapier` :
   `"n8n": {"type": "http", "url": "<URL>"}`.
   Authentification : suis la doc du service. Un jeton va dans `headers`
   sous la forme `${NOM_VARIABLE}`, jamais en clair dans le dépôt.
3. Donne ce serveur seulement à l'agent qui en a besoin (ex. un agent
   `expert-n8n`) : `mcp__n8n__*` dans `tools`, `n8n` dans `mcpServers`.
4. Garde les noms `n8n` et `zapier` : les règles `ask` de
   `.claude/settings.json` (`mcp__n8n__*`, `mcp__zapier__*`) utilisent ces
   noms. Tous les outils de ces serveurs demandent ta confirmation.
   Pour ne confirmer que les écritures (publication, exécution, écriture
   Zapier) : lis les noms exacts des outils avec `/mcp`, puis remplace la
   règle globale par une règle par outil (`mcp__n8n__<outil>`).

## Sécurité : ce qui protège vraiment
Vraie barrière (appliquée par le système) :
- Bac à sable (`sandbox.enabled`) : les commandes Bash, celles des
  sous-agents aussi, écrivent seulement dans le dossier du projet (et le
  dossier temporaire). Réseau limité aux domaines de `allowedDomains`
  (GitHub, npm, PyPI).
- Règles `deny`, `ask`, `allow` sur les outils intégrés (Read, Edit, Write)
  et MCP : appliquées par Claude Code, pas par le modèle.
- Confirmation demandée avant toute modification par un outil de fichier
  de : `docs/00-brief/`, `.claude/agents/revue-*.md`,
  `.claude/settings.json` (règles `Edit(...)`, qui couvrent aussi Write).

Pas une vraie barrière :
- Les règles `Bash(...)` filtrent le texte de la commande, pas le
  programme. Exemple : `git -C . push` échappe à `Bash(git push *)`.
- Les règles Read/Edit ne bloquent pas un script (Python, Node…) qui ouvre
  un fichier lui-même. Le bac à sable limite les écritures, pas la lecture
  des fichiers du projet.
- Sans bac à sable disponible (Linux sans bubblewrap, par exemple), les
  commandes tournent hors bac à sable. Vérifie avec `/sandbox`.
- Une commande bloquée par le bac à sable peut être relancée hors du bac à
  sable. Claude Code te le demande d'abord (titre « unsandboxed »).
  Refuse si tu ne sais pas pourquoi. Exception : une commande déjà en
  `allow` (ex. `git commit`) est relancée sans question.
- Les consignes des agents (« tu n'appliques rien ») : le modèle peut s'en
  écarter.

Effets du bac à sable à connaître :
- `git commit` et `git tag` fonctionnent (dossier du projet).
- `git push` en HTTPS vers GitHub passe ; en SSH, il échoue dans le bac à
  sable. Le push reste soumis à ton feu vert.
- `ssh`, `scp`, `rsync`, `docker` ne fonctionnent pas dans le bac à sable :
  ils passent par une relance hors bac à sable, donc par ta confirmation.
- Option plus stricte : `"allowUnsandboxedCommands": false` dans
  `sandbox`. Plus aucune relance hors bac à sable : tu lances toi-même ces
  commandes.

## À savoir
- Le dossier `.claude/agents/` doit exister au lancement de la session :
  les nouveaux agents sont alors chargés en quelques secondes.
- Les revues Fable peuvent consommer des crédits supplémentaires.
