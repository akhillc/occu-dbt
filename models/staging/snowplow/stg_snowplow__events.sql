with source as (
    select *
    from {{ source('snowplow', 'events')}}
)

select * from source