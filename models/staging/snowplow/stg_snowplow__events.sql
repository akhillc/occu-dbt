-- models/staging/snowplow/stg_snowplow__events.sql

with source as (
    select *
    from {{ source('snowplow', 'events')}}
)

select * from source