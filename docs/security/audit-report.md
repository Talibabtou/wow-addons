# Contrôles de sécurité du dépôt

Le contrôle porte sur les fichiers suivis dans la copie de travail et les dépendances déclarées dans les TOC. Il couvre les scripts, les workflows, les tests, les documents et tous les addons. Il ne lit ni le dossier du jeu ni les sauvegardes WoW.

## Preuves reproductibles

Depuis la racine du clone avec Python 3.10+ et Git, lancer `python scripts/security_evidence.py --sbom`. Le JSON CycloneDX 1.5 est écrit sur la sortie standard. Dans GitHub Actions, ouvrir le résumé de **Validation** ou de **Publication** et déplier **SBOM CycloneDX**. Le rapport est produit par `scripts/check.py` après le contrôle des sources. Vérifier également le résultat final du job.

L’inventaire reprend la version TOC de chaque module et les liens entre composants. Les propriétés `wow:required` et `wow:optional` distinguent les deux types de dépendances. Les versions externes inconnues restent absentes. Une dépendance déclarée ne prouve pas sa présence en jeu.

| Contrôle | Preuve et portée |
| --- | --- |
| Chemins et types Git | Refus des chemins privés, archives interdites, liens et sous-modules |
| Données de jeu | Seuls le contenu vide ou le commentaire public attendu sont admis dans les deux fichiers privés de PersonalBest |
| Contenu sensible | Recherche de formats courants de jetons GitHub, en-têtes de clés privées, chemins de profils Windows et liens individuels Warcraft Logs |
| Publication | Vérification du contenu des fichiers du module avant création du ZIP, puis test de l’archive et calcul SHA-256 |
| Régressions | [Tests synthétiques](../../tests/test_security_evidence.py) avec données factices et vérification de l’absence de ZIP en cas de rejet |

Les erreurs indiquent la règle et le chemin, sans afficher la valeur trouvée. En cas de secret réel déjà publié, le révoquer à la source, le remplacer puis traiter l’exposition dans l’historique. Ne jamais coller sa valeur dans une issue.

## Limites

Exécuter le contrôle avant le push. La validation distante intervient après l’envoi à GitHub. Les motifs ne détectent pas tous les secrets, les encodages ou les données anonymisées. Ce contrôle ne parcourt pas les anciens commits, ne recherche pas de CVE et ne remplace pas la revue du code ni celle des licences.
