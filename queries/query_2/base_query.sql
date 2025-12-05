WITH lateLineitemOrders AS (
    SELECT o.o_orderkey AS OrderKey,
        l.l_shipdate AS ShipDate,
        EXTRACT(YEAR FROM l.l_shipdate) AS ShipYear,
        EXTRACT(MONTH FROM l.l_shipdate) AS ShipMonth,
        c.c_nationkey AS NationKey,
        n.n_regionkey AS RegionKey,
        p.p_type AS ItemType
        FROM Orders o
            INNER JOIN customer c ON o.o_custkey = c.c_custkey
            INNER JOIN lineitem l ON o.o_orderkey = l.l_orderkey
            INNER JOIN nation n ON c.c_nationkey = n.n_nationkey
            INNER JOIN region r ON n.n_regionkey = r.r_regionkey
            INNER JOIN part p ON l.l_partkey = p.p_partkey
        WHERE l.l_receiptdate > l.l_commitdate
)
SELECT COUNT(DISTINCT llo.OrderKey) AS N_LateOrders,
    llo.ShipYear AS ShipYear,
    llo.ShipMonth AS ShipMonth,
    llo.NationKey AS CustomerNationKey,
    llo.RegionKey AS CustomerRegionKey,
    llo.ItemType AS ItemType
FROM lateLineitemOrders AS llo
WHERE llo.ShipYear IS NOT NULL
    AND llo.ShipMonth IS NOT NULL
    AND llo.NationKey IS NOT NULL
    AND llo.RegionKey IS NOT NULL
    AND llo.ItemType IS NOT NULL
    AND llo.ShipMonth = 7
    AND ItemType = 'ECONOMY ANODIZED COPPER'
GROUP BY ROLLUP(llo.ShipYear, llo.ShipMonth),
    ROLLUP(llo.RegionKey, llo.NationKey),
    ItemType