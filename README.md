# Template de projet — chef de projet + agents (Claude Code)

## Nouveau projet
1. Crée un dépôt à partir de ce template, puis clone-le.
2. Dépose la demande du client dans `docs/00-brief/`.
3. Lance `claude` à la racine du projet (connexion avec ton compte claude.ai).
4. Tape `/demarrage`.

## Commandes
- `/demarrage` : lance l'analyse du besoin.
- `/statut` : état du projet en dix lignes.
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
   `"n8n": {"type": "http", "url": "<URL>", "headers": {"Authorization": "Bearer ${N8N_MCP_TOKEN}"}}`.
   Le jeton reste dans une variable d'environnement, jamais dans le dépôt.
3. Donne ce serveur seulement à l'agent qui en a besoin (ex. un agent
   `expert-n8n`) : `mcp__n8n__*` dans `tools`, `n8n` dans `mcpServers`.

## À savoir
- Le dossier `.claude/agents/` doit exister au lancement de la session :
  les nouveaux agents sont alors chargés en quelques secondes.
- Les règles de `.claude/settings.json` filtrent les commandes usuelles,
  mais ne sont pas une barrière de sécurité absolue.
- Les revues Fable peuvent consommer des crédits supplémentaires.
