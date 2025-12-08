-- PART 1: CREATE TABLES
\echo 'Creating table customer...';
CREATE TABLE IF NOT EXISTS public.customer
(
    c_custkey INT PRIMARY KEY,
    c_name VARCHAR(25),
    c_address VARCHAR(40),
    c_nationkey INT, -- Identifier Foreign Key to n_nationkey
    c_phone CHAR(15),
    c_acctbal DECIMAL,
    c_mktsegment CHAR(10),
    c_comment VARCHAR(117)
    -- FOREIGN KEY (c_nationkey) REFERENCES nation(n_nationkey)
    -- ON DELETE CASCADE ON UPDATE CASCADE
)
TABLESPACE pg_default;
ALTER TABLE IF EXISTS public.customer
    OWNER TO postgres;
\echo 'customer table created.';


\echo 'Creating table lineitem...';
CREATE TABLE IF NOT EXISTS public.lineitem
(
    l_orderkey INT,
    l_partkey INT,
    l_suppkey INT,
    l_linenumber INT,
    l_quantity DECIMAL,
    l_extendedprice DECIMAL,
    l_discount DECIMAL,
    l_tax DECIMAL,
    l_returnflag CHAR(1),
    l_linestatus CHAR(1),
    l_shipdate DATE,
    l_commitdate DATE,
    l_receiptdate DATE,
    l_shipinstruct CHAR(25),
    l_shipmode CHAR(10),
    l_comment VARCHAR(44),
    PRIMARY KEY (l_orderkey, l_linenumber)
    -- FOREIGN KEY (l_orderkey) REFERENCES orders(o_orderkey),
    -- FOREIGN KEY (l_partkey, l_suppkey) REFERENCES partsupp(ps_partkey, ps_suppkey)
)
TABLESPACE pg_default;
ALTER TABLE IF EXISTS public.lineitem
    OWNER TO postgres;
\echo 'lineitem table created.';

\echo 'Creating table nation...';
CREATE TABLE IF NOT EXISTS public.region
(
    r_regionkey INT PRIMARY KEY, -- identifier 5 regions are populated
    r_name CHAR(25),
    r_comment VARCHAR(152)
)
TABLESPACE pg_default;
ALTER TABLE IF EXISTS public.region
    OWNER TO postgres;
\echo 'region table created.';

\echo 'Creating table nation...';
CREATE TABLE IF NOT EXISTS public.nation
(
    n_nationkey INT PRIMARY KEY, -- identifier 25 nations are populated
    n_name CHAR(25),
    n_regionkey INT, -- Foreign Key to r_regionkey
    n_comment VARCHAR(152)
    -- FOREIGN KEY (n_regionkey) REFERENCES region(r_regionkey)
    -- ON DELETE CASCADE ON UPDATE CASCADE
)
TABLESPACE pg_default;
ALTER TABLE IF EXISTS public.nation
    OWNER TO postgres;
\echo 'nation table created.';

\echo 'Creating table part...';
CREATE TABLE IF NOT EXISTS public.part
(
    p_partkey INT PRIMARY KEY, -- identifier SF*200,000 are populated
    p_name VARCHAR(55),
    p_mfgr CHAR(25),
    p_brand CHAR(10),
    p_type VARCHAR(25),
    p_size INT,
    p_container CHAR(10),
    p_retailprice DECIMAL,
    p_comment VARCHAR(23) -- variable text, size 23)
)
TABLESPACE pg_default;
ALTER TABLE IF EXISTS public.part
    OWNER TO postgres;
\echo 'part table created.';

\echo 'Creating table supplier...';
CREATE TABLE IF NOT EXISTS public.supplier
(
    s_suppkey INT PRIMARY KEY, -- identifier SF*10,000 are populated
    s_name CHAR(25),
    s_address VARCHAR(40),
    s_nationkey INT, -- Identifier Foreign Key to n_nationkey
    s_phone CHAR(15),
    s_acctbal DECIMAL,
    s_comment VARCHAR(101),
    FOREIGN KEY (s_nationkey) REFERENCES nation(n_nationkey)
    ON DELETE CASCADE ON UPDATE CASCADE
)
TABLESPACE pg_default;
ALTER TABLE IF EXISTS public.supplier
    OWNER TO postgres;
\echo 'supplier table created.';

\echo 'Creating table partsupp...';
CREATE TABLE IF NOT EXISTS public.partsupp
(
    ps_partkey INT,
    ps_suppkey INT,
    ps_availqty INT,
    ps_supplycost DECIMAL,
    ps_comment VARCHAR(199),
    PRIMARY KEY (ps_partkey, ps_suppkey),
    FOREIGN KEY (ps_partkey) REFERENCES part(p_partkey),
    FOREIGN KEY (ps_suppkey) REFERENCES supplier(s_suppkey)
)
TABLESPACE pg_default;
ALTER TABLE IF EXISTS public.partsupp
    OWNER TO postgres;
\echo 'partsupp table created.';

\echo 'Creating table orders...';
CREATE TABLE IF NOT EXISTS public.orders
(
    o_orderkey INT PRIMARY KEY, -- Identifier SF*1,500,000 are sparsely populated
    o_custkey INT, -- Foreign Key to c_custkey
    o_orderstatus CHAR(1),
    o_totalprice DECIMAL,
    o_orderdate DATE,
    o_orderpriority CHAR(15),
    o_clerk CHAR(15),
    o_shippriority INT,
    o_comment VARCHAR(79),
    FOREIGN KEY (o_custkey) REFERENCES customer(c_custkey)
    ON DELETE CASCADE ON UPDATE CASCADE
)
TABLESPACE pg_default;
ALTER TABLE IF EXISTS public.orders
    OWNER TO postgres;
\echo 'orders table created.';