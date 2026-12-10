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

## À savoir
- Le dossier `.claude/agents/` doit exister au lancement de la session :
  les nouveaux agents sont alors chargés en quelques secondes.
- Les règles de `.claude/settings.json` filtrent les commandes usuelles,
  mais ne sont pas une barrière de sécurité absolue.
- Les revues Fable peuvent consommer des crédits supplémentaires.
