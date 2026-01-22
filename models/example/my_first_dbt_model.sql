
/*
    Welcome to your first dbt model!
    Did you know that you can also configure models directly within SQL files?
    This will override configurations stated in dbt_project.yml

    Try changing "table" to "view" below
*/

{{ config(materialized='table') }}

with source_data as (

    select 100 as id
    union all
    select 200 as id
    union all
    select 300 as id

)

select *
from source_data
where id is not null
