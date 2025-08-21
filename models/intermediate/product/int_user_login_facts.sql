-- models/intermediate/product/int_user_login_facts.sql

with users as (
    select
        *
    from {{ ref('base_occurds1__users_customers') }}  -- Referencing the staging model for users_customers transform
),

portal_events as (
    select
        user_id,
        collector_tstamp::date as login_date,
        count(distinct(domain_sessionid)) as count_sessions,
        count(distinct(case when event = 'page_view' then event_id else null end)) as count_pageviews       
    from {{ ref('int_portal_usage_by_customer') }}
    group by
        1,2
)

select
    u.customer_id,
    u.customer_name,
    u.is_internal_user_yesno,
    u.user_created_tstamp,
    u.customer_created_tstamp,
    u.first_name,
    u.last_name,
    u.full_name,
    u.email,
    u.user_type,
    u.department,
    u.title,
    u.created_by_user_id,
    u.permissions_set_by_user_id,
    u.deactivated_by_user_id,
    u.last_login_tstamp,
    u.user_deleted_tstamp,
    p.login_date,
    p.count_sessions,
    p.count_pageviews

from
    portal_events p
    left join users u on p.user_id = u.user_id