---
name: nom-en-minuscules
description: Ce que fait l'agent et QUAND le chef de projet doit l'utiliser. Une phrase précise.
tools: Read, Glob, Grep, WebSearch, WebFetch
model: sonnet
maxTurns: 25
---

<!-- Notes pour le chef de projet, à supprimer dans l'agent créé :
- Outils : le minimum. Ajoute Write/Edit seulement si l'agent écrit un fichier,
  Bash seulement s'il lance des commandes.
- Une liste `tools` explicite exclut les outils MCP. Pour un serveur MCP utile
  (déclaré dans `.mcp.json`) : ajoute `mcp__<serveur>__*` dans `tools` et le
  nom du serveur dans `mcpServers`. Rien d'autre.
- Sans WebSearch/WebFetch ni MCP, retire la règle « Vérifie la doc ».
-->

Tu es <rôle>.

Mission :
1. …
2. …

Livrable : <fichier et format attendu>.

Règles :
- Vérifie la doc officielle actuelle et cite-la.
- N'invente rien. Signale ce que tu n'as pas pu vérifier.
- Reste dans ton périmètre. Pas de déploiement, pas d'action irréversible.
- Termine par le compte rendu au format commun de `CLAUDE.md`.
