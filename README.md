# WoW Addons • Talibabtou

[![Validation](https://github.com/Talibabtou/wow-addons/actions/workflows/check.yml/badge.svg)](https://github.com/Talibabtou/wow-addons/actions/workflows/check.yml)
![Client](https://img.shields.io/badge/WoW_Forever-16001-315a74)
![Langue](https://img.shields.io/badge/langue-frFR-427a52)

[Guide Windows et publication](docs/DEVELOPPEMENT.md) · [API et performances](docs/API.md) · [Historique](docs/HISTORIQUE.md) · [Téléchargements](https://github.com/Talibabtou/wow-addons/releases)

Extensions pour **WoW Forever**, client français. Chaque dossier sous [addons](addons/) correspond à un addon installable et garde sa propre version.

| Addon | Version et journal | Fonction | Dépendances |
| --- | --- | --- | --- |
| [PersonalBest](docs/addons/PersonalBest/README.md) · [code](addons/PersonalBest/) | [0.10.0-alpha](docs/addons/PersonalBest/CHANGELOG.md) | Sorties par niveau, historique des boss et All Stars | Aucune déclarée |
| [SmartSort](docs/addons/SmartSort/README.md) · [code](addons/SmartSort/) | [1.2.0](docs/addons/SmartSort/CHANGELOG.md) | Tri, cadenas et vente au marchand | FlareUI (facultatif) |
| [GearVault](docs/addons/GearVault/README.md) · [code](addons/GearVault/) | [1.1.4](docs/addons/GearVault/CHANGELOG.md) | Ensembles, comparaisons et cache de banque | SmartSort, FlareUI (facultatifs) |
| [NetWorth](docs/addons/NetWorth/README.md) · [code](addons/NetWorth/) | [1.1.7](docs/addons/NetWorth/CHANGELOG.md) | Fortune et valeur des stocks | Auctionator (facultatif) |
| [CleanTooltips](docs/addons/CleanTooltips/README.md) · [code](addons/CleanTooltips/) | [1.3.0](docs/addons/CleanTooltips/CHANGELOG.md) | Infobulles sans chargement du module HV | FlareUI (facultatif) |
| [MiniChart](docs/addons/MiniChart/README.md) · [code](addons/MiniChart/) | [2.1.2](docs/addons/MiniChart/CHANGELOG.md) | Historique des prix à l’hôtel des ventes avec Auctionator | **Auctionator requis** |
| [QuickTrack](docs/addons/QuickTrack/README.md) · [code](addons/QuickTrack/) | [1.3.2](docs/addons/QuickTrack/CHANGELOG.md) | Suivi des quêtes par zone, compatible avec Questie | Questie (facultatif) |
| [CritShakeForever](docs/addons/CritShakeForever/README.md) · [code](addons/CritShakeForever/) | [1.0.1 Classic](docs/addons/CritShakeForever/CHANGELOG.md) | Effet de caméra sur les coups critiques | Aucune déclarée |
| [RaidRoster](docs/addons/RaidRoster/README.md) · [code](addons/RaidRoster/) | [0.1.0 alpha](docs/addons/RaidRoster/CHANGELOG.md) | Raids, inscriptions et calendrier de guilde en cours de test | Aucune déclarée |

MiniChart nécessite une installation séparée d’Auctionator. Les autres addons du tableau peuvent être chargés seuls. Pour utiliser les ensembles de GearVault avec le tri et la vente groupée, active aussi SmartSort.

## Installation manuelle

1. Quitter WoW et sauvegarder les dossiers de l’addon et les données de `WTF` en dehors du jeu.
2. Copier uniquement le dossier de l’addon choisi dans `Interface/AddOns`. Par exemple, vérifier que le chemin obtenu est `Interface/AddOns/SmartSort/SmartSort.toc`.
3. Relancer le jeu et vérifier la version dans le fichier TOC. Comparer les versions avant de remplacer une installation plus récente.

GearVault et SmartSort sont indépendants depuis GearVault 1.1.0. Pour la vente groupée, vérifier les cadenas et les piles proposées avant de confirmer. Une vente déjà envoyée peut aboutir après un arrêt.

## Historique et vérification

Le [journal de restauration](docs/HISTORIQUE.md) distingue les sources disponibles des versions restant à retrouver. Le [catalogue](docs/versions.tsv) donne l’empreinte de chaque ZIP de référence et celle de son répertoire Git, y compris pour les modules conservés hors du dépôt public.

Depuis la racine, lancer `python scripts/verify.py` avec Python 3.10+ et Git. Pour vérifier une archive locale, utiliser `python scripts/verify.py chemin/vers/archive.zip`. Les fichiers ZIP ne sont pas suivis dans Git.

[Contrôles de sécurité et inventaire SBOM](docs/security/audit-report.md) · [Dépannage GitHub Actions](docs/ci/troubleshooting.md)

## Contributions et licences

Voir [AGENTS.md](AGENTS.md) pour les conventions de développement. Les licences et crédits sont propres à chaque module. CritShakeForever conserve [COPYING](addons/CritShakeForever/COPYING) et la [notice WombatLog](addons/CritShakeForever/LICENSE-WombatLog.txt).

Pour inventorier les ZIP du dossier Téléchargements sous Windows, depuis un terminal PowerShell ouvert dans le dépôt, lancer la commande suivante.

```powershell
py -3 scripts/verify.py "$HOME\Downloads"
```

Le script compare localement les empreintes des ZIP dont le nom commence par un nom d’addon connu. Un ZIP non référencé peut aussi être une copie recompressée. Vérifier son contenu avant de conclure à une nouvelle version.
