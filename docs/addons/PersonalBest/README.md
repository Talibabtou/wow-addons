# PersonalBest

Ouvre `/pbest` ou `/personalbest`. La fenêtre autonome ne dépend ni de FlareUI ni de RaidRoster. Elle reste fermée en combat si tu ne l’ouvres pas. Les données restent dans PersonalBestDB, par personnage. WoW les écrit à la déconnexion ou au rechargement de l’interface.

## Lecture

Sélectionne un combat. La comparaison utilise les victoires antérieures du même joueur sur le même boss, dans la même instance, le même mode, la même spécialisation et la même source, à un niveau d’objet près. Elle affiche l’écart de DPS à leur médiane. Le compteur et les imports restent séparés. Les imports datés du même jour sont exclus du calcul entre eux. La durée, les buffs et les affectations peuvent expliquer l’écart.

## Importer

Colle un lot PB1 dans **Importer**, clique sur **Vérifier**, puis **Enregistrer**. Exemple fictif pour un membre de guilde.

```text
G;2026-03-01;Exemple123;4;Joueur;Vindicte;Instance;Gardien;20;180;450.1;62;35;92.4
```

Dans l’ordre, indique P (personnel) ou G (guilde), date, identifiant du rapport, numéro de combat, joueur, spécialisation, instance, boss, mode, durée en secondes, DPS, niveau d’objet, parse historique et activité en pourcentage. Utilise un point décimal. Les trois derniers champs peuvent rester vides en conservant les séparateurs. Utilise ? pour un mode inconnu. Garde des libellés identiques entre rapports. Indique le royaume dans le nom des homonymes.

Un lot contient uniquement des victoires et au maximum 32 000 octets. Un doublon de rapport, combat et joueur est ignoré. Deux rapports distincts pour le même jour, joueur, boss, instance et durée déclenchent un avertissement. Garde une seule source pour un même combat. Si le percentile provient de la vue Parses du rapport au lieu de la fiche historique, ajoute le champ final `;rapport`. Un lien, un CSV brut ou un journal de combat doivent être convertis au préalable. Aucun téléchargement, partage ou envoi automatique.

## Test sur Forever

Active le compteur natif. Après un boss, attends dix secondes hors combat puis vérifie la date, le résultat, la durée et les dégâts par seconde. Vérifie la persistance après `/reload`. Un échec est conservé sans participer à la médiane.

La capture expérimentale dépend des événements de rencontre et des sessions lisibles du compteur. Un seul segment récent de même nom et de durée voisine est accepté. Le DPS local utilise les dégâts du joueur divisés par la durée de rencontre. Un segment ambigu ou protégé laisse le DPS vide. Le niveau d’objet provient du client ou d’une moyenne approximative des pièces accessibles. La spécialisation locale peut être représentée par son icône. Les groupes de monstres ordinaires et les donjons complets ne sont pas agrégés.

[Versions](CHANGELOG.md)
