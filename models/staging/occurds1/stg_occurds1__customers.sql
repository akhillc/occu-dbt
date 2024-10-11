with source as (
    select *
    from {{ source('occurds1', 'customers')}}
)

select * from source