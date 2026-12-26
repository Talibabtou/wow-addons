1.1.4 — Window scale
- Increase the main GearVault window and read-only bank cache to 110% of their previous scale. Adapt cache screen-fit calculations to the scaled coordinate space.
- No other functional changes.

1.1.3 — Bank cache layering
- Keep the read-only cache and its controls on LOW strata, independently of the MEDIUM GearVault panel, so overlap never covers the gear interface. Existing anchoring and visibility are unchanged.

1.1.2 — Native paper doll layout and combined bank cache
- Native left/right slot order, centered main hand/off hand/relic row, exactly three alternative slots.
- Shirt and tabard are cosmetic placeholders only; the existing 17 combat gear slots and saved presets are unchanged.
- Native single-piece slot artwork and quality frame; disable texture pixel snapping when supported, explicit relative frame levels above template decoration, no per-frame processing.
- Combined read-only bank cache: all saved bank slots in one grid, adaptive dimensions, scroll only when needed, native bag slot atlas, full-color icons and quality borders, snapshot date at bottom right.
- SmartSortAPI, comparison, transfers and SavedVariables unchanged.

1.1.1 — Bank cache button visibility
- Hide the Bank button while the real bank is open. Restore it when the bank closes; manual opening via /gv or minimap outside the bank is unchanged.
- No changes to SmartSort, saved data or equipment sets.

1.1.0 — Independent SmartSort addon
- GearVault owns equipment sets, score, comparison, bank cache and preset markers.
- Optional SmartSortAPI v1 provider for preset-aware sorting, hover and set transfers.
- Without SmartSort, set editing, comparison and bank cache work; physical set transfers are disabled.
- Original GearVaultDB is preserved, including the legacy smartSort data as a migration backup.

1.0.1 — Bank sorting acknowledgement fix
- Bank-only transaction acknowledgement handles delayed cursor/slot updates, equivalent shortened cursor links, completed swaps and temporarily missing GUIDs for distinguishable items.
- Retry an unchanged bank action without waiting on the unrelated source lock; do not retry an action with a partial acknowledgement.
- Bank pacing remains adaptive with a 120 ms minimum and 150 ms default. Bag pacing and explicit set transfers are unchanged.
- On interruption, the bank sort tooltip reports the actual pending phase and source/destination slots.
- 15 targeted Lua mock tests pass, including complete multi-tab sorts, bag regression and no-op on sorted inventories. Live Forever bank behavior remains unverified.

1.0.0 — Stable release
- Align the bank cache button with the close button in the GearVault title bar.
- Preserve RC8 behavior and existing SavedVariables.

0.9.0-rc8 — Interface and lock continuity
- Show the sorting indicator at the right edge of the native bag/bank search field, without editing the query. Fall back beside the sort button if the field is unavailable.
- Preserve pins while an item is equipped and when it returns to a bag. Persist equipment positions and reconcile by GUID; use a unique matching item if no GUID is available.
- Allow native right-click deposit/withdrawal of locked items while the personal bank is open. Retain the pin after acknowledgement; ordinary right-click use and selling remain blocked outside the bank.
- Adaptive sorting engine unchanged from RC7. Ten targeted Lua mock tests pass; in-game behavior and final appearance still need validation.

0.9.0-rc7 — Adaptive SmartSort
- Start at a 60 ms action interval, learn per bags/bank, slow on an unchanged action, and accelerate after ten acknowledged actions (15–800 ms limits).
- Retry an unchanged pickup, split, or drop even when no initial lock was visible. Compare both slot contents and the cursor before retrying; wait for visible locks and a grace interval. Stop on bounded failure or unexpected state rather than replaying a changed transaction.
- Keep learned interval and success streak in existing per-character SavedVariables. Show interval and slowdown count in the sort button tooltip.
- Preserve live pin updates, final inventory validation, sorted no-op behavior, and original transfer pacing.
- Simulated client tests include rate limiting, temporary slot locks, full and partial inventories, stack merges, and permanent refusal; actual Forever behavior is unverified.

0.9.0-rc6 — Fast sorting
- Direct occupied-slot exchanges instead of optional empty-slot detours.
- Return the displaced item immediately when expected contents are visible; do not wait for the other slot to unlock. A drop can be retried once after an observed lock clears and the cursor/target remain unchanged.
- Empty-slot partner locks are retry hints rather than unconditional scheduling barriers.
- Up to eight immediately acknowledged moves per frame, with a 4 ms CPU budget when the profiling API is available. Event-driven waits have a 15 ms fallback during sorting only.
- Preserve actual busy-slot checks, cursor/content validation, pin updates, final verification, and emergency stop. Set transfers retain their previous waiting rules.
- Simulated testing with both permissive and strict temporary locks; actual client/server behavior remains to be verified in game.

0.9.0-rc4 — SmartSort scheduling rework
- Commit a sorting move once its resulting slot contents are visible and the cursor is empty, without waiting for unrelated slot unlocks. Never reuse a busy slot; guard newly emptied slots until their partner unlocks.
- Pick another eligible move while prior slots settle. Use spare gap slots for occupied cycles when multiple safe empty buffers are available; retain the conservative exchange path for full inventories.
- Wake on inventory/cursor/lock events, with a bounded fallback only during a pending job. No background polling.
- Verify both partitions once at the end; no full replanning in a pending move. No-op sort starts no job.
- A pickup with no observable effect, empty cursor and unchanged/unlocked slots is aborted after 1.5 seconds rather than timing out after 12 seconds. Never replay a pickup blindly.
- Hover the sort button for last sort duration, move count and observed wait time; failed jobs include a reason. No chat output.
- Set transfers keep their stricter existing acknowledgement rules. Other addon modules unchanged.
- Tested in a simulated client; real Forever server acknowledgement behaviour still needs in-game validation.

0.9.0-rc3: preflight before busy state; no-op does not start a job; remove fixed post-move delay; finish on exact final contents and empty cursor without waiting for a redundant unlock; pending operations still require acknowledgement.

0.9.0-rc2: finish immediately acknowledged cursor phases in the same frame;
retry genuinely pending cursor acknowledgements at 40 ms only while busy.
The sort button ignores both left and right clicks during a job, displays
Tri… / Sorting… to its left, and returns to the ordinary sorted/unsorted state.
Emergency /gvsort stop remains available. Bank cache button raised above the title bar.
No global cursor texture override or removal of server acknowledgement checks.

Targeted changes in 0.9.0-rc1:
- Bank cache no longer auto-opens. A persistent "Banque" button toggles it.
- Read-only bank snapshot rebuilt as a closer bank-like panel with right-side tabs.
- Locked items allow modified left clicks (notably Shift+Left quick search / chat link).
- Bag sorting is allowed with merchant and Auction House open; bank actions still require their own safe context.
- Hover highlighting now follows native item-set pieces (T0/T0.5, etc.) instead of GearVault custom sets only.
- Comparison suppresses duplicate MP5 equip-effect lines when already represented numerically.

GearVault 1.0.0 (Forever, Interface 16001)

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
Use /gvsort stop to stop; completed moves are not undone. Do not manually move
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
