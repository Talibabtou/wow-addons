# RaidRoster 0.1.0 — alpha de validation

WoW Forever, interface 16001. Indépendant de GearVault, SmartSort, Auctionator et FlareUI. Aucune modification des autres addons. Aucun service externe.

## Installation

Fermer le jeu, extraire le dossier `RaidRoster` dans `Interface/AddOns`, activer l'addon sur les deux comptes. Ouvrir la guilde (`J` par défaut) : le bouton **Raids** doit apparaître dans son en-tête si le cadre natif est accessible. Sinon `/rr` ouvre la fenêtre. `/rr diag` ouvre le diagnostic ; `/rr sync` demande un échange et ouvre le diagnostic. Le bouton Calendrier WoW donne accès au calendrier lorsque le client expose le contrôle correspondant.

## Parcours

- Premier jet : les rangs natifs 0 et 1 (GM et premier rang sous le GM) peuvent créer les rosters et raids. Seul leur créateur peut modifier les données dont il est responsable. Si votre guilde emploie d'autres rangs d'officiers, cela sera configurable dans une prochaine version. Les autres membres répondent à leurs propres raids.
- Onglet Rosters : + Roster, nom et nombre de tanks/heals/DPS, Enregistrer. Saisir une partie du nom d'un membre dans la recherche à droite ; cliquer Ajouter, puis le bouton de rôle et le bouton de statut pour passer entre titulaire, bench et retiré. + Raid crée un événement associé à ce roster. La sélection initiale est copiée, elle ne change pas automatiquement avec le roster permanent.
- Onglet Raids : ouvrir un raid, choisir son rôle et cliquer Disponible, Incertain ou Indisponible. Le responsable peut modifier les rôles et les sélections (les boutons cyclent les états). Une réponse personnelle n'écrase pas la décision du RL. La date est civile, format AAAA-MM-JJ HH:MM, heure serveur ; la fin est indicative. Les compos obligatoires sont une liste libre de texte (pas encore un contrôle des sacs).
- Une réponse non confirmée par un autre client est marquée locale ; le diagnostic compte ces modifications. Une réponse de plus de 72 h, ou antérieure à la modification du raid, est à revalider. Une présence non observée depuis plus de 72 h ou inconnue est à contacter. `~` signifie estimation tirée de la dernière connexion fournie par le roster natif si disponible. Les données relayées gardent la date initiale. Un échange avec un pair n'indique pas une synchronisation complète de la guilde.

## Calendrier natif (expérimental)

1. Ouvrir le calendrier natif au moins une fois, attendre son chargement, puis fermer le détail d'un événement éventuel.
2. Créer un raid de test dans RaidRoster. Vérifier la date. Cliquer **Publier calendrier** (GM/rang 1 et responsable de l'événement). RaidRoster appelle les fonctions natives de création lors du clic. Le titre contient un suffixe RR unique et la description contient l'identifiant, la fin et les compos.
3. Vérifier que l'événement est réellement visible dans le calendrier des deux joueurs. Une demande n'est pas une confirmation. Si le client bloque l'action, ne pas multiplier les tentatives : la publication en attente est conservée et nécessite une vérification manuelle. Aucune recréation, suppression ou modification automatique du calendrier.
4. Pour lire les inscriptions des membres sans addon : ouvrir l'événement exact dans le calendrier natif, puis sélectionner le raid dans RaidRoster et cliquer **Lire réponses natives**. Les réponses natives sont affichées distinctement (`Nat:` et âge du relevé), sans écraser celles de l'addon ; elles ne sont pas encore synchronisées ni converties en sélection. Le nom de statut est celui de l'API.
5. Modifier ou annuler un raid déjà publié exige également une correction manuelle dans le calendrier natif. RaidRoster indique les divergences de date/titre/annulation détectables ; il ne vérifie pas encore toutes les modifications de description. Aucun double événement automatique.

## Tests à deux (dans une vraie guilde, utiliser des événements de test)

A : GM ou rang 1, B : membre classique. Avant toute mutation, vérifier les identités complètes et le même identifiant de guilde dans Diagnostic. Dans les deux clients, cliquer Synchro : les noms des pairs doivent apparaître et les compteurs d'envoi/réception augmenter, même sans raid. Si le rang A n'est pas autorisé, tester les communications sans créer de raid ou demander à un officier autorisé de participer.

1. A crée un roster, ajoute B. B ouvre Rosters : même équipe, rôle, titulaire. Si absent, cliquer Synchro, attendre la file vide puis faire une capture des diagnostics des deux comptes.
2. A crée un raid via + Raid. B répond Disponible. A place B sur le bench. B doit voir à la fois Disponible et Bench.
3. B se déconnecte. A change l'heure du raid. B se reconnecte puis ouvre RaidRoster : nouvelle heure et ancienne réponse à revalider. B répond à nouveau. Vérifier la date d'origine de l'inscription.
4. A se déconnecte ; B change sa réponse. B reste connecté, A revient et vérifie. Tester aussi A/B déconnectés sans chevauchement : les changements ne peuvent pas parvenir à un autre client sans connexion simultanée ou relais.
5. /reload sur chacun ; comparer les données. Tester un membre hors ligne ou jamais observé ; le statut doit rester distinct de la disponibilité.
6. Publier un événement test et vérifier la présence native sur les deux comptes ; vérifier qu'un deuxième clic ne produit pas de doublon. Lire une réponse depuis le calendrier. Supprimer l'événement de test manuellement dans le calendrier après les essais.
7. Ouvrir/fermer la guilde, RaidRoster et le calendrier. Vérifier l'absence de Lua errors. Tester le comportement en combat (pas de mutation ni d'envoi de données initié par l'addon en combat).

## Architecture et limites connues

- Core : données versionnées par guilde, enregistrements à auteur unique et révisions monotones, annulation conservée, validation de schéma. Les noms régionaux Forever sont normalisés ; clé de guilde de repli nom/royaume/faction. Pas de délégation ni de reprise de responsabilité dans cette alpha.
- Sync : messages `GUILD` / `WHISPER`, fragments bornés, somme de contrôle non cryptographique, ACK d'un pair, reprise sur demande/connexion, snapshot borné depuis jusqu'à trois pairs. Le protocole est volontairement simple pour ce premier test : il envoie les enregistrements complets à la demande (pas encore de diff global optimisé). Les relais sont acceptés de pairs sollicités ; les droits de l'auteur sont vérifiés sur le roster courant. Un membre modifiant son addon pourrait falsifier des données relayées ; ce n'est pas une authentification cryptographique. En cas de conflit, la version existante est conservée et un rejet est diagnostiqué, sans interface de résolution encore. Les messages en combat peuvent être indisponibles ; resynchroniser après combat si nécessaire.
- Stockage : RaidRosterDB et RaidRosterCharDB. WoW les écrit à la déconnexion/reload ; une panne avant sauvegarde peut perdre des mutations non répliquées. Aucun effacement de données ni compactage automatique. Maximum 5 000 enregistrements dans cette alpha ; tester sur un roster pilote, pas sur des années d'historique. Une sauvegarde de WTF est recommandée.
- UI : bouton enfant du cadre natif de guilde, fenêtre indépendante de style Blizzard, pas de remplacement des onglets natifs ni de hooks protégés. Intégration exacte et rendu à valider.
- Non implémenté : récurrences, permissions configurables, synchronisation bidirectionnelle native automatique, invitations de raid, groupes, vérification des consommables dans les sacs, statistiques, logs, historique avancé, mini-map, anti-conflits complet, cache/digest différentiel. Ne pas utiliser cette alpha comme unique registre de raids réels avant validation.

## Validation hors jeu

Syntaxe des 5 fichiers Lua vérifiée avec Lua 5.4. Simulateur à trois clients : identité avec nom de famille, rôles/rangs, roster, long événement fragmenté, inscriptions, bench, refus d'écriture non autorisée, publication simulée/anti-doublon, relais hors ligne, révisions anciennes, annulation, rechargement et messages mal formés. Smoke test avec objets UI simulés : construction des vues et bouton de guilde. Pas de test dans le client WoW ni de rendu réel. Le comportement réseau et les appels matériels du calendrier doivent être testés par les joueurs.
