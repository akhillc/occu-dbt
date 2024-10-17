-- models/staging/occurds1/stg_occurds1__customers.sql

with source as (
    select *
    from {{ source('occurds1', 'customers')}}
)

select * from source