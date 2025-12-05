-- PART 4: populate the database tables with data from .tbl files


-- Populate the smaller tables in one transaction, to reduce I/O overhead
BEGIN;
RAISE NOTICE 'Loading region table...';
COPY public.region FROM '/data/region_mod.tbl' DELIMITER '|' CSV;
RAISE NOTICE 'region table loaded.\n';

RAISE NOTICE 'Loading nation table...';
COPY public.nation FROM '/data/nation_mod.tbl' DELIMITER '|' CSV;
RAISE NOTICE 'nation table loaded.\n';

RAISE NOTICE 'Loading supplier table...';
COPY public.supplier FROM '/data/supplier_mod.tbl' DELIMITER '|' CSV;
RAISE NOTICE 'supplier table loaded.\n';

RAISE NOTICE 'Loading customer table...';
COPY public.customer FROM '/data/customer_mod.tbl' DELIMITER '|' CSV;
RAISE NOTICE 'customer table loaded.\n';

RAISE NOTICE 'Loading part table...';
COPY public.part FROM '/data/part_mod.tbl' DELIMITER '|' CSV;
RAISE NOTICE 'part table loaded.\n';
COMMIT;

-- Populate the larger tables individually to rollback in case of errors

BEGIN;
RAISE NOTICE 'Loading partsupp table...';
COPY public.partsupp FROM '/data/partsupp_mod.tbl' DELIMITER '|' CSV;
RAISE NOTICE 'partsupp table loaded.\n';
COMMIT;

BEGIN;
RAISE NOTICE 'Loading orders table...';
COPY public.orders FROM '/data/orders_mod.tbl' DELIMITER '|' CSV;
RAISE NOTICE 'orders table loaded.\n';
COMMIT;

BEGIN;
RAISE NOTICE 'Loading lineitem table...';
COPY public.lineitem FROM '/data/lineitem_mod.tbl' DELIMITER '|' CSV;
RAISE NOTICE 'lineitem table loaded.\n';
COMMIT;