# PersonalBest

Ouvre `/pbest` ou `/personalbest`. La fenêtre autonome ne dépend ni de FlareUI ni de RaidRoster. Elle reste fermée en combat si tu ne l’ouvres pas. Les données restent dans PersonalBestDB, par personnage. WoW les écrit à la déconnexion ou au rechargement de l’interface.

## Progression

Sur un boss, la ligne sous le record donne l’écart avec la médiane des victoires antérieures à iLvl ±1. Le parse est exprimé en points et le DPS en pourcentage. Le nombre de victoires indique la taille de l’échantillon. La ligne reste vide sans référence. Le parse apparaît seulement si tous les combats comparés ont un percentile du même type. La durée du combat et la composition du groupe peuvent aussi expliquer les écarts.

Dans **Dégâts par sort**, ouvre **Comparer All Stars** sur une victoire personnelle avec une référence disponible. La barre du haut correspond à ta part des dégâts, celle du bas en bleu à la part du premier de ta spécialisation sur le raid, lors de son meilleur DPS sur ce boss. Les deux barres partagent la même échelle, relative à la plus grande part. La dernière colonne donne les deux DPS dans le même ordre. Un tiret indique une source absente du relevé. Les sorts de même nom sont regroupés pour cette vue. **Mes dégâts** rétablit les montants individuels.

## Dégâts par sort

Sélectionner une ligne puis utiliser le bouton sous le tableau de gauche pour les sorts du boss ou des packs. La vue de comparaison ou de détail reste sélectionnée. Les barres sont relatives à la première source. Les sources absentes sont signalées. Le compteur est interrogé à nouveau si les détails tardent à arriver. Les anciens détails disponibles sont conservés sous forme compacte après 30 boss ou 10 visites. Le volume total augmente avec les combats. Les relevés déjà privés de détail ne sont pas reconstitués.

Les boss en doré disposent du détail. Sélectionner la ligne puis utiliser le bouton sous la liste. Blanc pour les attaques automatiques, violet pour les effets auxiliaires reconnus, jaune pour les autres sorts. La durée et l’iLvl viennent du combat au meilleur DPS, qui peut différer du meilleur parse. La ventilation All Stars nécessite un relevé du combat correspondant. Les DPS arrondis donnent des montants approximatifs. Les infobulles comptent les pièces du profil quand les données sont en cache. Les effets sans seuil lisible restent neutres.

## Lecture

Raid compare la sélection à la meilleure victoire de la même source, du même type de parse, personnage, niveau, spécialisation et format sur ce boss. Le parse prime puis le DPS départage les égalités. Sans parse, le DPS sert de référence. Les écarts valent sélection moins référence. Détails du combat conserve les statistiques du rapport.

Le premier All Stars est celui de la spécialisation sur le raid. Son meilleur parse et son meilleur DPS sur le boss peuvent provenir de combats différents. Les objets du profil ne donnent pas l’iLvl de ce record. Les liens sélectionnent l’adresse à copier avec Ctrl+C. La version publique renvoie au classement, les identifiants individuels restent locaux.


Clique sur Date, Parse, Rencontre, DPS ou iLvl pour trier, puis clique à nouveau pour inverser. Les valeurs absentes restent à la fin. Les imports sans niveau de Hyjal, Onyxia et Barrow Deeps reçoivent le niveau 60 avec une mention de sa provenance. Les niveaux explicites et les donjons sont préservés.

Sélectionne un combat. La comparaison utilise les victoires antérieures du même joueur sur le même boss, dans la même instance, le même mode, la même classe, le même niveau de personnage, la même spécialisation et la même source, à un niveau d’objet près. Elle affiche l’écart de DPS à leur médiane. Le compteur et les imports restent séparés. Les imports datés du même jour sont exclus du calcul entre eux. La durée, les buffs et les affectations peuvent expliquer l’écart.

## Importer

Colle un lot PB1 dans **Importer**, clique sur **Vérifier**, puis **Enregistrer**. Exemple fictif pour un membre de guilde.

```text
G;2026-03-01;Exemple123;4;Joueur;Vindicte;Instance;Gardien;20;180;450.1;62;35;92.4;historique;PALADIN;60
```

Pour les quatorze premiers champs, indique P (personnel) ou G (guilde), date, identifiant du rapport, numéro de combat, joueur, spécialisation, instance, boss, mode, durée en secondes, DPS, niveau d’objet, parse historique et activité en pourcentage. Utilise un point décimal. Les champs 12 à 14 peuvent rester vides en conservant les séparateurs. Utilise ? pour un mode inconnu. Garde des libellés identiques entre rapports. Indique le royaume dans le nom des homonymes.

Un lot contient uniquement des victoires et au maximum 32 000 octets. Un doublon de rapport, combat et joueur est ignoré. Deux rapports distincts pour le même jour, joueur, boss, instance et durée déclenchent un avertissement. Garde une seule source pour un même combat. Si le percentile provient de la vue Parses du rapport au lieu de la fiche historique, ajoute le champ final `;rapport`. Un lien, un CSV brut ou un journal de combat doivent être convertis au préalable. Pour comparer, renseigne les trois derniers champs de l’exemple avec le type de percentile (historique ou rapport), la classe en anglais et en majuscules et le niveau du personnage. Les anciens lots restent lisibles. Une métadonnée manquante exclut la comparaison. La médiane de guilde utilise les autres joueurs importés compatibles, par combat, sans mélanger le compteur local et les rapports. Aucun téléchargement, partage ou envoi automatique.

## Test sur Forever

Active le compteur natif. Après un boss, attends dix secondes hors combat puis vérifie la date, le résultat, la durée et les dégâts par seconde. Vérifie la persistance après `/reload`. Un échec est conservé sans participer à la médiane.

La capture expérimentale dépend des événements de rencontre et des sessions lisibles du compteur. Un seul segment récent de même nom et de durée voisine est accepté. Le DPS local utilise les dégâts du joueur divisés par la durée de rencontre. Un segment ambigu ou protégé laisse le DPS vide. Le niveau d’objet provient du client ou d’une moyenne approximative des pièces accessibles. La spécialisation locale peut être représentée par son icône.

## Donjons

Chaque entrée éligible crée une visite. Un rechargement sur place la conserve. Une sortie suivie d’une nouvelle entrée ouvre une autre visite, même s’il s’agit du même verrouillage. Le temps inclut les trajets. En donjon, la colonne DPS affiche les dégâts du personnage divisés par la durée cumulée des segments de combat lisibles. Cela inclut les packs, les boss et les tentatives ratées. Le panneau de droite indique aussi le DPS sur toute la visite, pauses et trajets compris. Ce dernier chiffre évolue avec le temps écoulé et se recalcule à l’ouverture ou à la mise à jour des résultats.

Chaque segment du compteur natif est compté une seule fois par identifiant depuis l’entrée. Un segment peut contenir plusieurs packs. Le détail des boss dans Donjons et la moyenne des victoires sont indépendants du total. Un astérisque indique une couverture potentiellement partielle (compteur réinitialisé, segment protégé ou manquant). Un tiret signifie que la mesure manque. Une ancienne visite ou un raid conserve le calcul limité aux boss vaincus.

Pour tester, entrer dans un donjon de son niveau, tuer un pack, attendre la fin du combat puis ouvrir Donjons. Vérifier le nombre de segments, engager un boss et contrôler sa ligne dans Donjons. Après une pause, rouvrir la fenêtre pour vérifier que seul le DPS sur la visite baisse. Les identifiants de segments restent temporaires, les totaux, les montants par sort et la couverture sont sauvegardés.

Le filtre local utilise les identifiants de carte du client et les plages inclusives de Runs.lua. Les plages proviennent des données de donjons Forever disponibles localement. Les complexes à plusieurs ailes utilisent leur enveloppe commune sauf quand une aile du Monastère écarlate est identifiée. Les raids sont ouverts à la collecte au niveau 60. Un donjon inconnu est ignoré et son identifiant apparaît dans l’état. Le filtre ne modifie pas les archives déjà enregistrées.

Les tableaux numériques visits et bosses ne conservent ni événements individuels ni listes de joueurs. Les ajouts ne parcourent pas l’historique. La fenêtre trie à l’ouverture ou au changement de filtre et libère la liste de travail à la fermeture. Pas de purge automatique.

La fenêtre conserve les indices des combats locaux et lit les fiches visibles. Pour les longues listes, le filtre et le tri avancent par lots sur plusieurs images. Seules les pages atteintes sont ordonnées complètement. Changer de filtre ou fermer la fenêtre interrompt le travail. La commande `lua5.4 tests/personalbest_load.lua` mesure la mémoire de la liste de boss et le temps de calcul sur 10 000, 50 000 et 100 000 combats synthétiques. Cette mesure exclut les données enregistrées et le rendu WoW.

## All Stars

Le filtre de rôle Healers seul conserve le classement des dégâts. Utiliser Soins (metric=hps) pour les soigneurs. Les dissipations individuelles et le sursoin se lisent sur le même combat que le maximum de HPS. Les points All Stars restent ceux du site. Les comparaisons personnelles de dégâts excluent les profils de soin.

Le fichier commun contient une seule photographie des records pour tous les personnages. Le champ interne dps contient le débit de la métrique sélectionnée, avec healing=true pour les HPS. Les contributions sont enregistrées en dixièmes par seconde et décodées à l’ouverture. Aucun événement brut ni rapport nominatif dans ce fichier. Les montants calculés sont approximatifs.

La base personnelle garde l’historique complet. Un index temporaire par boss accélère les comparaisons. La liste chronologique ne construit les fiches détaillées que pour les lignes visibles. Les tris, les recherches et les sauvegardes restent sensibles au volume total.

Un score tel que ~98 est provisoire chez Warcraft Logs. Le marqueur appartient au parse du boss, indépendamment du classement All Stars et du combat au meilleur débit. Vérifier le statut à chaque actualisation, même si la valeur est inchangée. Les lignes confirmées n’ont aucun préfixe. Si un rapport est incohérent, conserver la dernière référence vérifiée sans associer les sorts d’un ancien joueur à son successeur.

Le relevé regroupe les cent premières places par rôle, toutes régions. Chaque spécialisation affiche son meilleur rang observé, les points associés et son nombre de places. Les ex æquo suivent l’ordre publié. Pour une spé absente du top 100 général, le classement filtré fournit son premier profil. La mention >100 indique un rang général inconnu au-delà de la centième place. Ce profil compte pour zéro place dans le top 100. Les points agrégés d’un raid ne sont pas des DPS, des HPS ni des percentiles par boss.

| Raid | DPS | Tanks | Soigneurs |
| --- | --- | --- | --- |
| Barrow Deeps | [Top 100](https://fr.forever.warcraftlogs.com/zone/rankings/3003?class=DPS&boss=-1) | [Top 100](https://fr.forever.warcraftlogs.com/zone/rankings/3003?class=Tanks&boss=-1) | [Top 100](https://fr.forever.warcraftlogs.com/zone/rankings/3003?boss=-1&metric=hps) |
| Hyjal Summit | [Top 100](https://fr.forever.warcraftlogs.com/zone/rankings/3002?class=DPS&boss=-1) | [Top 100](https://fr.forever.warcraftlogs.com/zone/rankings/3002?class=Tanks&boss=-1) | [Top 100](https://fr.forever.warcraftlogs.com/zone/rankings/3002?boss=-1&metric=hps) |
| Onyxia | [Top 100](https://fr.forever.warcraftlogs.com/zone/rankings/3001?class=DPS&boss=-1) | [Top 100](https://fr.forever.warcraftlogs.com/zone/rankings/3001?class=Tanks&boss=-1) | [Top 100](https://fr.forever.warcraftlogs.com/zone/rankings/3001?boss=-1&metric=hps) |

Pour actualiser AllStars.lua, relever ces neuf tableaux au même moment. Conserver pour chaque spécialisation le premier rang, son score et le nombre de lignes parmi les 100 premières. Relever aussi les objets du profil et les meilleurs HPS des soigneurs ou DPS des autres rôles pour la seule spécialisation classée pour chaque boss. Conserver la liste complète des boss sur la première ligne de chaque tableau. Actualiser la date du relevé et lancer les tests. Les noms et les liens des joueurs restent hors du dépôt.

[Versions](CHANGELOG.md)

## Navigation

La molette change de page dans Raid, Guilde, Donjons et All Stars. Un clic sur une spécialisation affiche son meilleur rang dans les trois raids pour le rôle choisi. Les points sont propres au raid. La fiche affiche le premier de la spé, ses meilleurs DPS par boss et les objets visibles sur son profil. Les objets peuvent différer de ceux portés lors des records. Un tiret indique un record absent. Les égalités suivent l’ordre du site. Les noms sont locaux dans Leaders.lua et les fiches publiques restent anonymes.

Le lot local est réessayé à l’ouverture pour le personnage reconnu. Si Raid est vide et qu’un lot est disponible, vérifier le nom affiché avant de cliquer sur « Charger mon historique privé ». Ce bouton importe sur le personnage connecté. Les combats déjà importés sont ignorés.
