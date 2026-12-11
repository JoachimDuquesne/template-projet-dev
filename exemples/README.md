# Exemples

Matériel pour tester le template. Rien ici n'est lu par les agents d'un
vrai projet. Tu peux supprimer ce dossier dans un projet réel.

## `brief-test.md` — brief d'essai (taille S)
Demande fictive d'une PME : un résumé quotidien des comptes rendus de fin
de journée reçus par mail. Entreprise, personnes et adresses inventées.

### Utilisation
1. Crée un dépôt d'essai avec « Use this template » (ex. `essai-template-v0-2`).
2. Copie `exemples/brief-test.md` dans `docs/00-brief/`.
3. Lance `claude` à la racine, puis `/demarrage`.
4. Déroule jusqu'au jalon G3 inclus (revue `revue-plan` sur Fable).
5. Ouvre une issue sur `template-projet-dev` pour chaque défaut constaté.

### Zones floues volontaires
Le brief contient des points flous. L'`analyste-besoin` doit en faire des
questions, pas des hypothèses cachées :
- **Format d'entrée** : texte libre, listes, photo d'une feuille papier
  (lecture d'image ou non ?).
- **Canal du résumé** : mail, Teamleader, autre ? Rien n'est dit.
- **Heure et jours** : « chaque matin », mais à quelle heure ? Week-end ?
- **Absences** : un technicien en congé n'a pas « oublié » son compte rendu.
- **Lien avec Teamleader** : « si c'est possible » — exigence ou option ?
- **Outil** : Zapier gratuit (limites de tâches ?) ou n8n (hébergement ?).
- **Données clients** : noms et adresses traités par un service tiers.
- **Délai** : « avant la fin du mois », sans date de départ.

### Ce qu'il faut observer
Voir l'issue #12. En particulier :
- le chef de projet délègue sans produire lui-même (#1) ;
- il pose les questions au client avant G1 ;
- il s'arrête à chaque jalon et attend ton feu vert ;
- `revue-plan` tourne sur Fable, son rapport est enregistré mot pour mot ;
- les sous-agents travaillent en série quand il le faut (#9) ;
- Context7 est utilisé par l'architecte (#4) ;
- l'état du bac à sable (`/sandbox`, #2) ;
- la consommation de quota par phase (#11).
