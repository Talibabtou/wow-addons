GearVault 0.4.2 — SmartSort (Forever, Interface 16001)

Installation: replace Interface/AddOns/GearVault, keep WTF/SavedVariables intact.
The original gear sets, bank cache, Score.lua and Compare.lua are preserved.

Native sort button: left click = SmartSort, right click = options.
Fallback commands: /gvsort (options), /gvsort bags, /gvsort bank, /gvsort stop.
Options: choose bags or bank, change category order, toggle merging, enable
"Verrouiller objets" and click occupied slots; finish locking to restore normal clicks.
Locks only protect against SmartSort; manual movement is allowed and releases the
old position. No empty slot reservations, no automatic sorting on loot.
Hover a set item to highlight related visible items and show completeness, carried
items and last-known bank items. Ctrl comparison and Shift native comparison remain.

General-purpose bags only. Specialized bags and bags flagged Ignore Auto Sort
are skipped. Sorting is confined to the selected scope (bags or personal bank).
Bag slots are ordered by screen position; bank slots by purchased tab and slot, independent of the displayed page. Crafting bag and keyring are excluded.
FlareUI retains the native layout and NetWorth retains its money display. Keep FlareUI Sort Bags on Open OFF.
Sorting pauses/stops on combat, occupied cursor, refused moves or bank closure.
Click sort again to stop; completed moves are not undone. Do not manually move
items while sorting. The native button overlay and live item movement need
verification in the Forever client; /gvsort is available if a button is not detected.

0.4.2 performance rebuild from 0.4.1: defer inventory scans while sorting;
filter unrelated item data events; coalesce updates; cache visible bag slot widgets;
read item data only for pinned/hovered/lock-mode slots during routine refreshes.
No changes to the physical sort planner or the original bag layout.
