---
name: jalon
description: Prépare la validation d'un jalon (G1 à G5) et lance la revue Fable si le jalon l'exige.
disable-model-invocation: true
argument-hint: G1 | G2 | G3 | G4 | G5
---

Jalon demandé : $ARGUMENTS

1. Vérifie que les livrables de la phase existent et sont complets.
2. Pour G3, délègue d'abord à `revue-plan`. Pour G4, délègue d'abord à
   `revue-production`. Traite les remarques bloquantes, puis relance la revue.
3. Présente au client : livrables, verdict de revue s'il y en a un,
   remarques ouvertes, risques, et ce qui se passe après sa validation.
4. Attends son feu vert explicite. Note la décision dans `etat/journal.md`
   et fais un commit avec un tag (`g3-valide`, par exemple).
