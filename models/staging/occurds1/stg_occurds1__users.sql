-- models/staging/occurds1/stg_occurds1__users.sql

with source as (
    select *
    from {{ source('occurds1', 'users')}}
)

select * from source