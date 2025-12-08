-- PART 2: ADD MISSING CONSTRAINTS (FOREIGN KEYS)
ALTER TABLE customer
ADD CONSTRAINT fk_c_nationkey
FOREIGN KEY (c_nationkey) REFERENCES nation(n_nationkey)
ON DELETE CASCADE ON UPDATE CASCADE;
\echo 'Added foreign key constraint fk_c_nationkey to customer table.';

ALTER TABLE lineitem
ADD CONSTRAINT fk_l_orderkey
FOREIGN KEY (l_orderkey) REFERENCES orders(o_orderkey)
ON DELETE CASCADE ON UPDATE CASCADE;
\echo 'Added foreign key constraint fk_l_orderkey to lineitem table.';

ALTER TABLE lineitem
ADD CONSTRAINT fk_l_partsupp
FOREIGN KEY (l_partkey, l_suppkey) REFERENCES partsupp(ps_partkey, ps_suppkey)
ON DELETE CASCADE ON UPDATE CASCADE;
\echo 'Added foreign key constraint fk_l_partsupp to lineitem table.';

ALTER TABLE nation
ADD CONSTRAINT fk_n_regionkey
FOREIGN KEY (n_regionkey) REFERENCES region(r_regionkey)
ON DELETE CASCADE ON UPDATE CASCADE;
\echo 'Added foreign key constraint fk_n_regionkey to nation table.';