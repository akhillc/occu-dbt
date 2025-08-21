-- models/staging/occurds1/stg_occurds1__groupings_fa_view.sql

with source as (
    select *
    from {{ source('occurds1', 'groupings_fa_view')}}
)

select * from source