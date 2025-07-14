{{ config(materialized='table') }}


SELECT 
    O_ORDERDATE as order_date,
    SUM(O_TOTALPRICE) as daily_sales,
    SUM(SUM(O_TOTALPRICE)) OVER (
        ORDER BY O_ORDERDATE 
    ) as cumulative_sales
FROM "SNOWFLAKE_SAMPLE_DATA"."TPCH_SF1"."ORDERS"
GROUP BY O_ORDERDATE
ORDER BY O_ORDERDATE