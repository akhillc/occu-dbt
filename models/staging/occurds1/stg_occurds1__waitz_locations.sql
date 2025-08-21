-- models/staging/occurds1/stg_occurds1__waitz_locations.sql

with source as (
    select *
    from {{ source('occurds1', 'waitz_locations')}}
)

select * from source