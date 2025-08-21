-- models/staging/occurds1/stg_occurds1__waitz_sublocations.sql

with source as (
    select *
    from {{ source('occurds1', 'waitz_sublocations')}}
)

select * from source