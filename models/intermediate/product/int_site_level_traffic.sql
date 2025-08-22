-- models/intermediate/product/int_site_level_traffic.sql

with users as (
    select
        *
    from {{ ref('base_occurds1__users_customers') }}  -- Referencing the staging model for users_customers transform
),

events as (
    select
        *        
    from {{ ref('stg_snowplow__events') }}  -- Referencing the staging model for events
)

select
    p.collector_tstamp,
    p.app_id AS website,
    p.event_id,
    p.event,
    p.se_category,
    p.se_action,
    p.se_label,
    u.user_id,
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
    p.user_ipaddress,
    p.useragent,
    p.domain_userid,
    p.network_userid,
    p.domain_sessionid,
    p.domain_sessionidx,
    p.page_url,
    split_part(p.page_urlpath, '/', 2) as page_path,
    split_part(p.page_urlpath, '/', 3) as page_grouping_id,
    split_part(p.page_urlpath, '/', 4) as page_sub_path,
    p.refr_urlpath,
    p.refr_medium,
    p.refr_source,
    p.refr_term,
    p.mkt_medium,
    p.mkt_source,
    p.mkt_term,
    p.mkt_content,
    p.mkt_campaign

from 
    events p
    LEFT JOIN users u ON p.user_id = u.user_id

where
    p.event <> 'page_ping'