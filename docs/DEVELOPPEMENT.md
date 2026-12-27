# Du diagnostic à la publication

## Windows

Ouvrir le clone Git dans un projet local, à l’extérieur du dossier du jeu. Utiliser Python 3.10+ avec le lanceur `py`. Dans PowerShell à la racine du dépôt, adapter le chemin à l’installation Forever.

```powershell
$bags = 'D:\WoW\Interface\AddOns'
.\scripts\deploy.ps1 -AddOns $bags
py -3 scripts/verify.py "$HOME\Downloads"
.\scripts\deploy.ps1 -AddOns $bags -Addon SmartSort
```

Ces commandes lisent les fichiers localement. Le diagnostic compare aussi les fichiers dont la version TOC est identique. Un fichier local supplémentaire ou modifié mérite inspection avant remplacement. Pour restaurer un ancien paquet, comparer son SHA-256 et son TOC au catalogue. Les fichiers 7z ne sont pas analysés. Conserver les originaux hors du dépôt.

## Installer un addon validé

Quitter WoW et sauvegarder WTF. Vérifier la branche et le contenu du dossier source, y compris les fichiers non suivis. La copie exige que la liste des fichiers du module corresponde à l’index Git. Si la version du jeu est plus récente, conserver ses sources et étudier les différences avant de continuer.

Pour remplacer un addon, reprendre l’empreinte affichée par la simulation. Une nouvelle installation sans dossier existant ne demande pas d’empreinte.

```powershell
.\scripts\deploy.ps1 -AddOns $bags -Addon SmartSort -Apply -Expected 'EMPREINTE_A_REMPLACER'
```

Les sauvegardes sont sous `$env:LOCALAPPDATA\TaliWoWBackups`. Le script vérifie la copie et refuse les jonctions internes. Une erreur pendant le remplacement déclenche une tentative de restauration. En cas d’interruption brutale, fermer WoW, mettre de côté le dossier incomplet puis recopier la sauvegarde vérifiée. Le script ne touche pas aux SavedVariables.

## Contrôles et livraison

1. Créer une branche par changement. Modifier le module, la version du TOC, le tableau du README et le journal sous `docs/addons/NomAddon/CHANGELOG.md` avec un titre de niveau 2 contenant exactement la version.
2. Exécuter les contrôles ci-dessous. Ouvrir une PR, tester en jeu puis fusionner après validation. Les contrôles détectent des chemins privés connus, ils ne remplacent pas une revue des données publiées.
3. Depuis main à jour, créer un tag par module uniquement pour une livraison validée. Par exemple, après passage du TOC à 1.2.1, utiliser `git tag SmartSort/v1.2.1` puis `git push origin SmartSort/v1.2.1`. Éviter les envois globaux de tags de restauration.
4. Le workflow Publication vérifie que le commit appartient à main, contrôle le nom et la version, puis joint le ZIP et le SHA-256 à la release avec les notes du module. La version historique RaidRoster 0.1.0 reste une alpha. Le workflow refuse de la publier comme stable. Ne jamais réutiliser un tag.

```sh
python scripts/verify.py
python scripts/check.py
python -m unittest discover -s tests -v
lua5.4 addons/RaidRoster/Tests/test.lua addons/RaidRoster
lua5.4 tests/sales.lua
lua5.4 tests/sort.lua
python scripts/package_addon.py SmartSort/v1.2.0
```

Le dernier exemple construit seulement un ZIP local dans dist. Les tests Lua utilisent un client simulé. Pour un défaut visuel, joindre une capture recadrée et anonymisée provenant de la version concernée.
