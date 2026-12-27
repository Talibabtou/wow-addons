# Reconstruction du 26 décembre 2026

Les commits `archive(...)` importent les versions récupérées, regroupées par addon. Les dates Git indiquent la restauration. Le nom du paquet et le TOC peuvent différer, notamment pour GearVault 0.4.2-perf et RaidRoster 0.1.0-alpha.

## Ce qui a changé

- **CritShakeForever** — La variante Classic 1.0.1 réutilise le moteur solo dans tous les groupes. La branche expérimentale 2.0.1 est évoquée dans son README.
- **GearVault et SmartSort** — Les anciennes archives GearVault contiennent le tri. Le lot GearVault 1.1.0 et SmartSort 1.0.0 sépare les deux responsabilités. SmartSort 1.1.0 rassemble les moteurs de tri du sac et de la banque. La 1.1.1 limite les calculs pendant la vente et la 1.2.0 reprend la vente groupée de GoodDeals.
- **CleanTooltips et NetWorth** — Les sources récupérées documentent le travail sur les infobulles, les écrans de vente et la valorisation des stocks.
- **RaidRoster** — Première alpha conservée avec les tests hors ligne. La synchronisation réelle entre joueurs reste à vérifier.
- **VendorDeals → GoodDeals** — Le suivi des prix marchand est rejoint par le désenchantement. La version 1.5.0 transfère la vente à SmartSort 1.2.0. Ne pas activer VendorDeals et GoodDeals simultanément.
- **Auctionator Forever** — La version 360-Forever.0.2.0 conserve le dernier prix séparément et charge les historiques à la demande. Les sauvegardes de compte ne font pas partie des archives.

## Portée

Le catalogue décrit 52 versions de 9 modules issues de 51 ZIP de référence. Une même livraison peut contenir deux modules. Les doublons identiques ont été regroupés. Les sources Auctionator, GoodDeals et VendorDeals sont conservées dans la reconstruction privée. Auctionator contient une mention « All Rights Reserved ». GoodDeals et VendorDeals comportent selon les versions des données ou composants tiers à examiner avant diffusion.

## Pistes à compléter

Le relevé du client confirme QuickTrack 1.3.2, MiniChart 2.1.2 et CleanTooltips 1.3.0, intégrés depuis les dossiers installés. Auctionator 360-Forever.0.2.2 et GoodDeals 1.5.0 restent hors dépôt public. Ces relevés ne fournissent aucune empreinte de ZIP original.

Des échanges de décembre mentionnent QuickTrack 1.3.2, MiniChart 1.1.0, 1.2.0 et 2.0.2, NetWorth 1.1.4 et 1.1.5, CritShake 2.0.1, CleanTooltips 1.3.0 et Auctionator Forever 0.2.2. Ces indications restent à confronter aux archives originales. Il manque aussi plusieurs versions intermédiaires de GearVault, SmartSort 1.0.1 et CleanTooltips 1.2.2. L’ordre numérique ne suffit pas pour déduire la version installée.

## Vérifier un import

La colonne `sha256` porte sur le ZIP entier. La colonne `git_tree` identifie uniquement le sous-dossier de l’addon, noms et contenus compris. Pour une révision donnée, comparer avec `git rev-parse HEAD:addons/SmartSort` en remplaçant HEAD et le nom du module. Les archives supplémentaires pourront être intégrées sur une branche dédiée sans réécrire les commits publiés.

## Branches de restauration

Le dernier GearVault avec tri intégré est conservé sur `archive/gearvault-integrated`. Pour retrouver le code précédent, consulter les commits de cette branche sans la fusionner avec la nouvelle génération. Le lot GearVault 1.1.0 et SmartSort 1.0.0 marque le début de la génération séparée. Les deux versions sont restaurées à partir de leurs fichiers respectifs.

Le dépôt Git privé fourni séparément contient les 52 tags de restauration. Ses commits sont indépendants des commits GitHub. Les empreintes de répertoire sont comparables dans les deux dépôts.
