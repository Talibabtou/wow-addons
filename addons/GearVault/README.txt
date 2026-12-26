GearVault 0.6.1 — SmartSort (Forever, Interface 16001)

Installation: replace Interface/AddOns/GearVault, keep WTF/SavedVariables intact.
The original gear sets, bank cache, Score.lua and Compare.lua are preserved.

Native sort button: left click = SmartSort, right click = options.
Fallback commands: /gvsort (options), /gvsort bags, /gvsort bank, /gvsort stop.
Alt + left click on an occupied bag or personal bank slot toggles its lock.
Options: choose bags or bank, change category order, toggle merging.
Locking is exclusively Alt + left click.
Locks follow the item during movement and protect it from supported native
use, sale and destruction interactions. SmartSort places protected items first. No empty slot reservations, no automatic sorting on loot.
Hover a set item to highlight related visible items. No set summary is added to
item tooltips. Ctrl comparison and Shift native comparison remain.

General-purpose bags and the dedicated reagent bag are sorted separately.
Other specialized bags and bags flagged Ignore Auto Sort are skipped. Sorting is confined to the selected scope (bags or personal bank).
Bag slots are ordered by screen position; bank slots by purchased tab and slot, independent of the displayed page. The keyring is excluded.
FlareUI retains the native layout and NetWorth retains its money display. Keep FlareUI Sort Bags on Open OFF.
Sorting pauses/stops on combat, occupied cursor, refused moves or bank closure.
Click sort again to stop; completed moves are not undone. Do not manually move
items while sorting. The native button overlay and live item movement need
verification in the Forever client; /gvsort is available if a button is not detected.

0.4.2 performance rebuild from 0.4.1: defer inventory scans while sorting;
filter unrelated item data events; coalesce updates; cache visible bag slot widgets;
read item data only for pinned/hovered/lock-mode slots during routine refreshes.
No changes to the physical sort planner or the original bag layout.

0.4.3 tooltip fix: validate the actual item and its current owner before
adding set membership, including recycled bag/bank slots. Remove deferred
OnTooltipCleared refresh and avoid Show() in native item build hooks.
Empty and unrelated items receive no set summary.

0.4.4: Alt + left click toggles SmartSort protection without the options panel.
Modifier events only; no polling. Disabled in combat, during sorting or with an
occupied cursor. Ctrl and Shift combinations remain available to native UI.

0.4.5: remove the set summary from item tooltips entirely, including the
summary calculation and all associated tooltip hooks. Set highlighting remains.

0.4.6: direct-to-destination sorting; never select an empty destination as a
sorting goal. Prioritize moves to empty final item slots before occupied swaps.
Compact options, texture-based arrows and removal of manual locking mode.

0.4.7: bank-specific asynchronous cursor transaction with acknowledgement
checks and timeout; bag sorting unchanged. Read-only bank snapshot beside
GearVault when the personal bank is closed, with dimmed icons, stack counts,
hover tooltips and last scan timestamp. Reopen the bank to refresh old snapshots.

0.4.8: bank snapshot is enabled only for a manual GearVault opening via
the minimap button or /gv (/gearvault). It is always hidden while the live bank
is open, and manual sessions may restore it after the live bank closes.

0.4.9: standalone transparent gold lock icon, 16 x 16, top-left of
bag and bank slots. Lock interaction and sorting are unchanged.
All addon-generated chat messages are disabled, including sorting completion
and handled errors. Safety checks and stop conditions remain unchanged.

0.5.0: item locks follow manual bag/bank moves by GUID and observed
pickup destination. Right-click on locked slots is blocked; action-bar use
is unchanged. Locked slots remain excluded from SmartSort. Manual movement
is allowed outside the merchant and combat; standard delete prompts are
cancelled for protected cursor items, and the known native sell-all-junk
button is blocked when protected junk is present. No global item-use API
replacement, no auto-buyback, no chat messages. Third-party direct sale or
deletion APIs are not guaranteed to be intercepted.

0.5.1: include the dedicated reagent bag in the same bag sorting session,
using a separate plan and stack merges restricted to the reagent bag.
No automatic transfers between ordinary bags and the reagent bag.

0.5.2: gray sort button when the current sorting and merge plan is already satisfied.
Right click still opens SmartSort options. Optional bag sort on opening (off by default);
disable FlareUI native auto-sort to avoid conflicts. Event-driven checks only, no polling.

0.6.0: per-set Import (equipped gear), Withdraw (personal bank to bags), Deposit
(bags to personal bank). Main and alternative saved pieces are included, each
physical item only once. Equipped pieces stay equipped. Shared pieces move if
explicitly requested. Preflight requires unambiguous identity and enough free
ordinary destination slots; no swaps or automatic destruction. Explicit transfers
carry item locks, and use the bank acknowledgement engine. Chat stays silent;
progress and error details are on the set panel (hover the status line).
On interruption, confirmed moves remain in place; retry after resolving the cause.

0.6.1: locked items sort first within each eligible partition, using the existing
category order. Protected stacks never merge automatically. Bags and bank use
the same phased cursor engine, waiting for both slots before returning swapped
items. Lock records move only after confirmation. A swap between partially filled
identical protected/unprotected stacks requires a free temporary slot; otherwise
sorting stops safely.
