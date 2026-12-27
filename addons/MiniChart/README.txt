MiniChart 2.0.0 — Forever 1.60.1

No additional auction searches are initiated. Auctionator remains required.
The original v1.3.2 placement and chart controls are retained.

Data:
- Auctionator ProcessScan hook: observes supplied unit prices and quantities.
- Native commodity search events: accept only complete results with matching total quantity.
- Reference: weighted acquisition cost of cheapest 10% of available units (round up).
- One observation per 10-minute bucket; complete native results have priority over scan data,
  multi-row scan data over single-row observations. Latest observation of equal priority wins.
- Daily reference = median of depth observations when available; otherwise median of minima.
- Stock = mean of depth observations when available; otherwise mean of available observations.
- Historic Auctionator data: midpoint of observed minSeen and maxSeen (not a true mean).
  A lone minimum-only sample does not replace an existing historical midpoint.
- Previous days are compacted to daily aggregates when the item is next observed.
- Data stored locally in MiniChartDB, separate by region/realm/faction. No transfer or external service.
- No fabricated prices for days without observations. Beta-era daily buckets remain excluded.
- Footer compares the current lowest listed unit price to the SMA7 through today, independently
  of displayed chart range. Daily change at top compares current depth price to yesterday's reference.
- Stock change uses current available quantity vs yesterday's stored stock. Missing inputs -> dash.

Implementation written for MiniChart, inspired by the passive Auctionator ProcessScan hook documented
in AuctionHouseSync (https://github.com/Coldensjo/AuctionHouse). No third-party code bundled.
Internal Auctionator data formats can change. If the hook is unavailable, the chart falls back to
Auctionator historical data and complete native commodity search results.
