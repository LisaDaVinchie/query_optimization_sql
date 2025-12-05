-- PART 4: populate the database tables with data from .tbl files


-- Populate the smaller tables in one transaction, to reduce I/O overhead
BEGIN;
COPY public.region FROM '/data/region_mod.tbl' DELIMITER '|' CSV;
COPY public.nation FROM '/data/nation_mod.tbl' DELIMITER '|' CSV;
COPY public.supplier FROM '/data/supplier_mod.tbl' DELIMITER '|' CSV;
COPY public.customer FROM '/data/customer_mod.tbl' DELIMITER '|' CSV;
COPY public.part FROM '/data/part_mod.tbl' DELIMITER '|' CSV;
COMMIT;

-- Populate the larger tables individually to rollback in case of errors

BEGIN;
COPY public.partsupp FROM '/data/partsupp_mod.tbl' DELIMITER '|' CSV;
COMMIT;

BEGIN;
COPY public.orders FROM '/data/orders_mod.tbl' DELIMITER '|' CSV;
COMMIT;

BEGIN;
COPY public.lineitem FROM '/data/lineitem_mod.tbl' DELIMITER '|' CSV;
COMMIT;