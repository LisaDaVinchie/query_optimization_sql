-- PART 4: populate the database tables with data from .tbl files

-- Populate region table
COPY public.region FROM './data/region_mod.tbl' DELIMITER '|' CSV;

-- Populate nation table
COPY public.nation FROM './data/nation_mod.tbl' DELIMITER '|' CSV;

-- Populate supplier table
COPY public.supplier FROM './data/supplier_mod.tbl' DELIMITER '|' CSV;

-- Populate customer table
COPY public.customer FROM './data/customer_mod.tbl' DELIMITER '|' CSV;

-- Populate part table
COPY public.part FROM './data/part_mod.tbl' DELIMITER '|' CSV;

-- Populate partsupp table
COPY public.partsupp FROM './data/partsupp_mod.tbl' DELIMITER '|' CSV;

-- Populate orders table
COPY public.orders FROM './data/orders_mod.tbl' DELIMITER '|' CSV;

-- Populate lineitem table
COPY public.lineitem FROM './data/lineitem_mod.tbl' DELIMITER '|' CSV;