SmartSort 1.1.0 — shared transaction engine
Bags, reagent bag and bank use the same tolerant slot/cursor acknowledgement rules. Transfers retain their stricter existing checks. Complete a pickup/swap/return in the same frame whenever acknowledged; adaptive pacing applies between completed moves, with individual retries only for unacknowledged calls. No additional final pacing delay. Category preferences, saved locks, and API v1 are unchanged. Live cursor visibility depends on the client accepting immediate calls.

SmartSort 1.0.2 — category blocks and adaptive bank pace
Keep items already in the correct category block. Unassigned equipment sorted by descending item level; preset equipment by anatomical slot then descending item level. Identical stackable items are grouped contiguously within each category and lock status, with no alphabetical sorting.
Resolve reciprocal mismatches first. Bank adaptive minimum is now 15 ms (previously 120 ms); retain saved learned speed and all confirmation/retry checks.
All 1.0.1 auto-open and click shield fixes included; modifier events no longer hide shields while sorting.

SmartSort 1.0.1 — auto-open layout and click protection
Wait for the combined-bag layout to settle and reject incomplete visual grids.
All visible inventory slots (including empty slots) block mouse interactions during sorting/transfers.
Ordinary interaction resumes after completion or abort; pin protection remains.
No GearVault/API/DB or adaptive pacing changes.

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
