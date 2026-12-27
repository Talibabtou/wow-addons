# Consignes de développement

## Périmètre

- Client cible WoW Forever 16001, interface française. Respecter les chaînes localisées existantes et les cadres natifs. Préserver la compatibilité avec FlareUI.
- Travailler dans le dossier du module concerné. Vérifier son TOC, sa documentation, ses dépendances et ses consommateurs avant de modifier une API.
- SmartSort possède les cadenas, le tri et la vente. GearVault possède les ensembles. GoodDeals possède les offres et le désenchantement. Éviter les accès directs aux variables internes quand une API existe.
- Garder le nom Auctionator pour ses dépendances. Ne jamais ouvrir une base compacte v9 avec une version dont la compatibilité reste inconnue.

## Fiabilité

- Préférer les événements aux boucles permanentes. Regrouper les rafraîchissements et mesurer séparément l’activité au repos et en charge.
- Préserver les SavedVariables, les clés par personnage et les historiques. Toute migration doit être testée sur des données synthétiques avec un retour arrière vérifié.
- Avant une vente, vérifier emplacement, pile, GUID, lien et protections. Attendre la disparition de la pile et le crédit reçu. Arrêter en cas de doute. Tester aussi le sac de composants et la fermeture du marchand.
- Tester les actions sensibles hors combat et en combat, le curseur occupé et les dépendances facultatives absentes. Indiquer clairement les tests simulés et les tests en jeu restant à faire.

## Git et livraison

- Avant chaque PR, relire les audits ECC Tools des PR précédentes et les commentaires associés. Vérifier les constats pertinents dans les sources et les tests. Corriger les problèmes confirmés et expliquer dans la PR les recommandations écartées. Distinguer les contrôles neutres des échecs.

- Utiliser une branche courte par changement. Garder les commits ciblés, par exemple `fix(SmartSort): préserver les cadenas pendant une vente`.
- Pour une restauration, conserver les octets d’origine, les crédits et le numéro du TOC. Distinguer une version rapportée d’une source vérifiée. Ne pas inventer de date ou d’auteur.
- Pour une nouvelle livraison, mettre à jour uniquement la version du module et son journal. Préférer les tags `NomAddon/vX.Y.Z`. Ne pas déplacer un tag publié.
- Exécuter `python scripts/verify.py`, contrôler la syntaxe Lua et lancer les tests disponibles. Pour RaidRoster, depuis son dossier, utiliser `lua Tests/test.lua .` avec Lua 5.4.
- Conserver les archives privées, fichiers de compte, sauvegardes, identifiants, notes de discussion et données du client hors Git public. Vérifier la redistribution des composants tiers avant tout import.
- Pour déployer, sauvegarder et remplacer le seul addon visé. Ne jamais synchroniser la racine du jeu ni effacer les autres addons.
