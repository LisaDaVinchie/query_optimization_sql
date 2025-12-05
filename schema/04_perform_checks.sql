-- PART 3: ADD MISSING CONSTRAINTS (CHECKS)
-- Part table
ALTER TABLE part
ADD CONSTRAINT part_partkey_check CHECK (p_partkey >= 0);
-- Supplier table
ALTER TABLE supplier
ADD CONSTRAINT supplier_suppkey_check CHECK (s_suppkey >= 0);
-- Customer table
ALTER TABLE customer
ADD CONSTRAINT customer_custkey_check CHECK (c_custkey >= 0);
-- Partsupp table
ALTER TABLE partsupp
ADD CONSTRAINT partsupp_partkey_check CHECK (ps_partkey >= 0);
-- Region table
ALTER TABLE region
ADD CONSTRAINT region_regionkey_check CHECK (r_regionkey >= 0);
-- Nation table
ALTER TABLE nation
ADD CONSTRAINT nation_nationkey_check CHECK (n_nationkey >= 0);
-- Part table
ALTER TABLE part
ADD CONSTRAINT part_size_check CHECK (p_size >= 0),
ADD CONSTRAINT part_retailprice_check CHECK (p_retailprice >= 0);
-- Partsupp table
ALTER TABLE partsupp
ADD CONSTRAINT partsupp_availqty_check CHECK (ps_availqty >= 0),
ADD CONSTRAINT partsupp_supplycost_check CHECK (ps_supplycost >= 0);
-- Orders table
ALTER TABLE orders
ADD CONSTRAINT orders_totalprice_check CHECK (o_totalprice >= 0);
-- Lineitem table
ALTER TABLE lineitem
ADD CONSTRAINT lineitem_quantity_check CHECK (l_quantity >= 0),
ADD CONSTRAINT lineitem_extendedprice_check CHECK (l_extendedprice >= 0),
ADD CONSTRAINT lineitem_tax_check CHECK (l_tax >= 0);
-- Lineitem table
ALTER TABLE lineitem
ADD CONSTRAINT lineitem_discount_range_check CHECK (l_discount >= 0.00 AND l_discount <= 1.00),
ADD CONSTRAINT lineitem_shipdate_receiptdate_check CHECK (l_shipdate <= l_receiptdate);