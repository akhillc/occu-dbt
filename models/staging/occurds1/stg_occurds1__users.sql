with source as (
    select *
    from {{ source('occurds1', 'users')}}
)

select * from source