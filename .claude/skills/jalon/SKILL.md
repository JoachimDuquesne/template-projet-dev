---
name: jalon
description: Prépare la validation d'un jalon (G1 à G5) et lance la revue Fable si le jalon l'exige.
disable-model-invocation: true
argument-hint: G1 | G2 | G3 | G4 | G5
---

Jalon demandé : $ARGUMENTS

Applique maintenant, pour ce jalon, la « Procédure de jalon » de
`.claude/agents/chef-de-projet.md` :
- livrables complets ;
- revue `revue-plan` (G3) ou `revue-production` (G4), bloquants traités,
  revue relancée ;
- présentation au client, attente de son feu vert explicite ;
- entrée au journal, commit et tag `gN-valide`.
