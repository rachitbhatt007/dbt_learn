{{ config(materialized='incremental', unique_key='row_time') }}

select *, to_time(concat(T_HOUR::varchar, ':', T_MINUTE, ':', T_SECOND)) 
as row_time from "SNOWFLAKE_SAMPLE_DATA"."TPCDS_SF10TCL"."TIME_DIM"  
where row_time <= current_time

{% if is_incremental() %}
  and row_time > (select max(row_time) from {{ this }})
{% endif %}