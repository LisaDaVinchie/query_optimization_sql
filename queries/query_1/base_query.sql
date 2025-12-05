SELECT EXTRACT(YEAR FROM l_shipdate) AS year,
    EXTRACT(MONTH FROM l_shipdate) AS month,
    CASE
        WHEN EXTRACT(MONTH FROM l_shipdate) BETWEEN 1 AND 3 THEN 'Q1'
        WHEN EXTRACT(MONTH FROM l_shipdate) BETWEEN 4 AND 6 THEN 'Q2'
        WHEN EXTRACT(MONTH FROM l_shipdate) BETWEEN 7 AND 9 THEN 'Q3'
        ELSE 'Q4'
    END AS quarter,
    p.p_type AS part_type,
    n_export.n_nationkey AS exporting_nation_key,
    n_export.n_name AS exporting_nation,
    r_export.r_regionkey AS exporting_region_key,
    r_export.r_name AS exporting_region,
    n_import.n_nationkey AS importing_nation_key,
    n_import.n_name AS importing_nation,
    r_import.r_regionkey AS importing_region_key,
    r_import.r_name AS importing_region,
    SUM(l_extendedprice * (1 - l_discount)) AS revenue
FROM lineitem l
JOIN part p ON l.l_partkey = p.p_partkey
JOIN supplier s ON l.l_suppkey = s.s_suppkey
JOIN nation n_export
    ON s.s_nationkey = n_export.n_nationkey
JOIN region r_export
    ON n_export.n_regionkey = r_export.r_regionkey
JOIN orders o ON l.l_orderkey = o.o_orderkey
JOIN customer c ON o.o_custkey = c.c_custkey
JOIN nation n_import
    ON c.c_nationkey = n_import.n_nationkey
JOIN region r_import
ON n_import.n_regionkey = r_import.r_regionkey
-- REPLACE value1 AND value2 WITH WHAT YOU NEED, THEN UNCOMMENT THE FOLLOWING:
-- WHERE
    -- p.p_type = 'value1'
    -- AND s.s_nationkey = 'value2'
-- using the following as an example:
WHERE
    p.p_type = 'LARGE BURNISHED COPPER'
    AND s.s_nationkey = '3'
GROUP BY EXTRACT(YEAR FROM l_shipdate),
    EXTRACT(MONTH FROM l_shipdate),
    quarter,
    p.p_type,
    n_export.n_nationkey,
    r_export.r_regionkey,
    n_import.n_nationkey,
    r_import.r_regionkey
ORDER BY year, quarter, month,
    part_type, exporting_nation_key, exporting_region_key;