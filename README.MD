# 🗄️ SQL Database Schema Project

This project contains the SQL schema for a relational database inspired by the TPC-H benchmark.  
The schema includes 8 interconnected tables — Customer, Nation, Region, Supplier, Part, PartSupp, Orders, and LineItem — and demonstrates the use of primary keys, foreign keys, constraints, and normalization principles.

---

## 📚 Table of Contents

- [Overview](#-overview)
- [Entity–Relationship Diagram](#entity–relationship-diagram)
- [Database Schema](#-database-schema)
- [How to Use](#-how-to-use)
- [Files in This Repository](#-files-in-this-repository)
- [Technologies](#-technologies)
- [License](#-license)

---

## 📌 Overview

This repository provides:

- A complete SQL script to create the database schema  
- Table definitions with primary and foreign key constraints  
- A graphical Entity–Relationship Diagram (ERD)  
- Optional sample queries and improvements  

This project is suitable for learning relational modeling, practicing SQL, or showcasing database design skills in a portfolio.

---

## 🧩 Entity–Relationship Diagram

### Mermaid ERD (renders on GitHub)

```mermaid
erDiagram

    CUSTOMER ||--o{ ORDERS : places
    ORDERS ||--o{ LINEITEM : contains
    REGION ||--o{ NATION : has
    NATION ||--o{ CUSTOMER : has
    NATION ||--o{ SUPPLIER : has
    PART ||--o{ PARTSUPP : includes
    SUPPLIER ||--o{ PARTSUPP : supplies
    PARTSUPP ||--o{ LINEITEM : referenced

    CUSTOMER {
        INT c_custkey PK
        VARCHAR c_name
        VARCHAR c_address
        INT c_nationkey FK
        CHAR c_phone
        DECIMAL c_acctbal
        VARCHAR c_mktsegment
        VARCHAR c_comment
    }

    NATION {
        INT n_nationkey PK
        VARCHAR n_name
        INT n_regionkey FK
        VARCHAR n_comment
    }

    REGION {
        INT r_regionkey PK
        VARCHAR r_name
        VARCHAR r_comment
    }

    SUPPLIER {
        INT s_suppkey PK
        VARCHAR s_name
        VARCHAR s_address
        INT s_nationkey FK
        CHAR s_phone
        DECIMAL s_acctbal
        VARCHAR s_comment
    }

    PART {
        INT p_partkey PK
        VARCHAR p_name
        VARCHAR p_mfgr
        VARCHAR p_brand
        VARCHAR p_type
        INT p_size
        VARCHAR p_container
        DECIMAL p_retailprice
        VARCHAR p_comment
    }

    PARTSUPP {
        INT ps_partkey PK
        INT ps_suppkey PK
        INT ps_availqty
        DECIMAL ps_supplycost
        VARCHAR ps_comment
    }

    ORDERS {
        INT o_orderkey PK
        INT o_custkey FK
        CHAR o_orderstatus
        DECIMAL o_totalprice
        DATE o_orderdate
        VARCHAR o_orderpriority
        VARCHAR o_clerk
        INT o_shippriority
        VARCHAR o_comment
    }

    LINEITEM {
        INT l_orderkey PK
        INT l_linenumber PK
        INT l_partkey FK
        INT l_suppkey FK
        DECIMAL l_quantity
        DECIMAL l_extendedprice
        DECIMAL l_discount
        DECIMAL l_tax
        CHAR l_returnflag
        CHAR l_linestatus
        DATE l_shipdate
        DATE l_commitdate
        DATE l_receiptdate
        VARCHAR l_shipinstruct
        VARCHAR l_shipmode
        VARCHAR l_comment
    }
