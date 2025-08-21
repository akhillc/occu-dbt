-- models/staging/occurds1/stg_occurds1__buildings.sql

with source as (
    select *
    from {{ source('occurds1', 'buildings')}}
)

select * from source