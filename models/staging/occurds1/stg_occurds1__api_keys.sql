-- models/staging/occurds1/stg_occurds1__api_keys.sql

with source as (
    select *
    from {{ source('occurds1', 'api_keys')}}
)

select * from source