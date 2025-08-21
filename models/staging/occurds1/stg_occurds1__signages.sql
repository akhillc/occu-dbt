-- models/staging/occurds1/stg_occurds1__signages.sql

with source as (
    select *
    from {{ source('occurds1', 'signages')}}
)

select * from source