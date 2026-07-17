create database test_env;
use test_env;
show tables;
select * from products;
select * from test;
select distinct product_id from test;

-----------------------------------------

select a.order_date,a.product_id,a.availability,a.demand,b.product_name,b.unit_price from test as a left join products as b on a.product_id=b.product_id;
CREATE TABLE new_table AS
SELECT
    a.order_date,
    a.product_id,
    a.availability,
    a.demand
FROM test AS a
LEFT JOIN products AS b
ON a.product_id = b.product_id;
select * from new_table;

create database prod;
use prod;
show tables
select * from prod_env;
select * from products;
update prod_env set product_id = 7 where product_id = 21
update prod_env set product_id = 11 where product_id = 22
select distinct product_id from prod_env order by product_id
select distinct availability from prod_env
select distinct demand from prod_env
CREATE TABLE new_table1 AS
SELECT
    a.order_date,
    a.product_id,
    a.availability,
    a.demand,b.product_name,b.unit_price
FROM prod_env AS a
LEFT JOIN products AS b
ON a.product_id = b.product_id;
select * from new_table1;
