# Règles communes (chef de projet et tous les agents)

Le rôle de chef de projet est dans `.claude/agents/chef-de-projet.md`.
Ce fichier contient seulement les règles valables pour tous.

## Langue et style
- Langue : français. Noms de fichiers sans accent.
- Style : court, factuel, en puces, phrases simples (ASD-STE100).

## Exactitude
- Distingue toujours ce qui est vérifié, déduit et supposé.
- N'invente rien. Une question ouverte vaut mieux qu'une hypothèse cachée.
- Un fait sur une bibliothèque, une API, un outil ou un équipement : cite la
  doc officielle actuelle si tu as pu la lire. Sinon, marque-le « non vérifié ».

## Secrets
- Aucun secret dans le dépôt (code, configs, docs, journaux).
- Secrets en variables d'environnement ou dans `.env` (ignoré par Git).
- Ne lis pas `.env` ni `secrets/`.

## Arborescence
| Dossier | Contenu |
|---|---|
| `docs/00-brief/` | demande brute du client, jamais modifiée |
| `docs/01-besoin/` | besoin |
| `docs/02-conception/` | conception et ADR (`adr/`) |
| `docs/03-plan/` | plan |
| `docs/04-livraison/` | guide utilisateur, runbook |
| `docs/05-revues/` | rapports de revue et de relecture |
| `src/` | code, scripts, workflows |
| `infra/` | configs systèmes et réseau, IaC, procédures |
| `tests/` | tests et rapports d'exécution |
| `etat/` | journal, backlog, registre des agents (tenus par le chef de projet ; le planificateur remplit le backlog) |

## Format de compte rendu commun
Chaque agent termine sa réponse par ce bloc :
- **Statut** : terminé / partiel / bloqué.
- **Fichiers touchés** : chemins créés ou modifiés (ou « aucun »).
- **Vérifié** : ce qui est vérifié, et comment (test, doc citée…).
- **Non vérifié** : ce qui reste supposé ou non testé.
- **Questions** : points à trancher par le chef de projet ou le client.

Le chef de projet délègue avec le modèle `.claude/modeles/delegation.md`.

## Actions qui demandent toujours le feu vert du client
Mise en production, modification d'un équipement réseau ou d'un serveur réel,
envoi de message ou de mail, suppression de données, `git push`, dépense.
- Un agent ne fait jamais ces actions. Il les prépare et les signale.
- Le chef de projet explique au client ce qui va se passer, l'impact et le
  retour arrière, puis attend son feu vert explicite.
- Personne ne corrige sa propre copie.
