SmartSort 1.0.0 — extracted from GearVault 1.0.1

Install both new folders together for the first login on each character.
Replace the old GearVault folder entirely; do not merge. Keep the WTF folder and back it up.
SmartSortDB (per character) copies GearVaultDB.smartSort on first login if present.
Old settings are not deleted or modified by the migration. Subsequent sessions use only SmartSortDB.
Do not enable the old GearVault alongside standalone SmartSort.

Standalone: item locks, bank/bag sorting, adaptive speed, bank right-click protection logic, native set highlighting.
Optional GearVault: preset ordering, highlighting on virtual/cache slots, transfers with the same lock-aware engine.
Without GearVault, preset-specific ordering categories are inactive; ordinary gear is sorted as unassigned.
/smartsort or /gvsort: options; bags, bank, stop as before.

API v1: global SmartSortAPI.
RegisterPresetProvider({GetSets, ResolveItem, BankReady, OnTransferStatus, OnBusyChanged})
GetSets returns read-only role -> {slots,alts} tables; records contain link and optional guid/name.
ResolveItem(record) returns where, record with bag/slot/link; BankReady returns boolean.
OnTransferStatus(role,short,detail,error); OnBusyChanged(boolean).
NotifyPresetsChanged(); IsBusy(); TransferSet(role,direction); RegisterHoverTarget(frame,getRecord).
No dependency on GearVault at load time. Keep API v1 stable when editing the sorting engine.
Bank sorting algorithm unchanged from GearVault 1.0.1; live validation still required.
