# Interfaces entre addons

## SmartSort et GearVault

Le point d’entrée est la table globale facultative `SmartSortAPI`, version 1. Tester chaque fonction avant de l’appeler. Les détails d’implémentation se trouvent dans [Core.lua](../addons/SmartSort/Core.lua) et [Sell.lua](../addons/SmartSort/Sell.lua).

| Fonction | Usage |
| --- | --- |
| `RegisterPresetProvider(p)` | Enregistre le fournisseur de sets. Il expose GetSets, ResolveItem et BankReady. OnBusyChanged et OnTransferStatus sont facultatifs. |
| `NotifyPresetsChanged()` | Signale une modification des ensembles. |
| `TransferSet(role, direction)` | Avec fournisseur et banque disponibles, demande un transfert par withdraw ou deposit. |
| `RegisterHoverTarget(frame, getRecord)` | Associe un survol à un objet. |
| `IsBusy()` | Signale un tri, un transfert, un aperçu de vente ou une vente en cours. |
| `IsSelling()` | Vrai aussi pendant l’aperçu. |
| `IsProtected(bag, slot, info, guid)` | Contrôle les cadenas et les références GearVault. Ne suffit pas à autoriser une vente. |

## Valorisation

[NetWorth](../addons/NetWorth/NetWorth.lua) utilise Auctionator.API.v1 quand disponible. Les fonctions concernées sont GetAuctionPriceByItemLink, GetAuctionPriceByItemID et RegisterForDBUpdate. Ne pas modifier directement la base de prix. Pour les intégrations, tester aussi un client sans Auctionator.

## Mesure reproductible

Depuis la racine, `lua5.4 tests/sort.lua` simule 50 ventes espacées de 400 ms, avec une pile protégée. SmartSort 1.2.0 effectue une seule analyse complète après cette série et aucune reconstruction de la grille pendant les ventes. Ce test contrôle le nombre d’appels, sans mesurer la charge CPU ou GPU du client. L’instrumentation dépend des noms des fonctions Lua.
