# Dépannage GitHub Actions

Ouvrir **Actions → Validation**, vérifier le commit et la tentative, puis consulter chaque job. Pour un diagnostic en lecture seule avec GitHub CLI depuis le clone, remplacer 123 par l’identifiant numérique de l’exécution dans son URL.

```sh
gh api repos/{owner}/{repo}/actions/runs/123/jobs | python scripts/ci_diagnosis.py
```

La commande affiche les états dans l’ordre de la réponse. Elle ne modifie aucun job. Une réponse paginée incomplète doit être consultée dans GitHub. Le résultat décrit un instant, sans prédire la cause exacte.

| État ou signal | Vérification et suite |
| --- | --- |
| aucun-job | Vérifier le déclencheur, la branche, les autorisations et une éventuelle approbation en attente. |
| attente-machine | Aucune machine attribuée. Comparer les étiquettes avec la dernière réussite, les limites du compte et [GitHub Status](https://www.githubstatus.com/). Si l’attente persiste et que la tentative est toujours en file, annuler cette tentative puis relancer tous les jobs une fois. |
| queued avec machine ou in_progress | Ouvrir les étapes et contrôler la dernière activité avant d’intervenir. |
| failure | Lire la première étape en erreur. Reproduire localement le test concerné avant de relancer. |
| timed_out | Contrôler la durée de l’étape, les accès réseau et les boucles. Ne pas augmenter le délai sans diagnostic. |
| cancelled | Vérifier la dernière tentative et son commit avant toute relance. |
| luac absent | Installer Lua 5.4 avec son compilateur, puis relancer `python scripts/check.py`. |
| private-stub ou motif sensible | Retirer les données privées du clone selon le [guide de sécurité](../security/audit-report.md). |
| Échec de publication | Vérifier la provenance du tag, la version du TOC et le contenu du ZIP. Ne pas déplacer un tag publié. |

## Rejouer sans accès réseau

`python -m unittest discover -s tests -p "test_security_evidence.py" -v` exerce les [cas de panne simulés](../../tests/fixtures/ci-failure-modes.json), le compilateur absent et le rejet d’un paquet privé. Les deux jobs en file sans machine reproduisent la situation observée sur la PR 9. Les données sont synthétiques. Aucun journal privé n’est nécessaire.
