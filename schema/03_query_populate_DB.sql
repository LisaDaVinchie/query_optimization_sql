-- PART 4: populate the database tables with data from .tbl files


-- Populate region table
BEGIN;
COPY public.region FROM './data/region_mod.tbl' DELIMITER '|' CSV;
COMMIT;

-- Populate nation table
BEGIN;
COPY public.nation FROM './data/nation_mod.tbl' DELIMITER '|' CSV;
COMMIT;

-- Populate supplier table
BEGIN;
COPY public.supplier FROM './data/supplier_mod.tbl' DELIMITER '|' CSV;
COMMIT;

-- Populate customer table
BEGIN;
COPY public.customer FROM './data/customer_mod.tbl' DELIMITER '|' CSV;
COMMIT;

-- Populate part table
BEGIN;
COPY public.part FROM './data/part_mod.tbl' DELIMITER '|' CSV;
COMMIT;

-- Populate partsupp table
BEGIN;
COPY public.partsupp FROM './data/partsupp_mod.tbl' DELIMITER '|' CSV;
COMMIT;

-- Populate orders table
BEGIN;
COPY public.orders FROM './data/orders_mod.tbl' DELIMITER '|' CSV;
COMMIT;

-- Populate lineitem table
BEGIN;
COPY public.lineitem FROM './data/lineitem_mod.tbl' DELIMITER '|' CSV;
COMMIT;