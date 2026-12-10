---
name: demarrage
description: Démarre un nouveau projet à partir du brief déposé dans docs/00-brief.
disable-model-invocation: true
---

1. Lis `docs/00-brief/`. S'il est vide, demande au client de déposer sa demande.
2. Résume le brief en trois lignes au client.
3. Repère les spécialités nécessaires (logiciel, automatisation, systèmes,
   réseau…) et crée les agents spécialisés manquants selon `.claude/agents/chef-de-projet.md`.
4. Délègue à `analyste-besoin`.
5. Présente le besoin et les questions ouvertes au client : jalon G1.
6. Mets à jour `etat/` et fais un commit.
