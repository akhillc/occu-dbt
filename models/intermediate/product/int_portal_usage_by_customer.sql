-- models/intermediate/product/int_portal_usage_by_customer.sql

with users as (
    select
        *
    from {{ ref('base_occurds1__users_customers') }}  -- Referencing the staging model for users_customers transform
),

portal_events as (
    select
        *        
    from {{ ref('stg_snowplow__events') }} -- Referencing the staging model for events
    where app_id = 'occu-portal' -- including only portal events
)

select
    p.collector_tstamp,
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
    p.page_urlpath,
    split_part(p.page_urlpath, '/', 2) as page_path,
    split_part(p.page_urlpath, '/', 3) as page_grouping_id,
    split_part(p.page_urlpath, '/', 4) as page_sub_path,
    case
		when split_part(p.page_urlpath, '/', 4) = 'occupancy' then 'occupancy'
		when split_part(p.page_urlpath, '/', 2) = 'live-data' then 'live-data'
		when split_part(p.page_urlpath, '/', 4) = 'visitors' then 'visitors'
		when split_part(p.page_urlpath, '/', 4) = 'dwell-time' then 'dwell-time'
		else null end
	as data_product_viewed,
    {{ dbt_utils.get_url_parameter('page_url', 'startDate') }} AS page_deeplink_start_date,
    {{ dbt_utils.get_url_parameter('page_url', 'endDate') }} AS page_deeplink_end_date,
    {{ dbt_utils.get_url_parameter('page_url', 'daysOfWeek') }} AS page_deeplink_days_of_week,
    {{ dbt_utils.get_url_parameter('page_url', 'startHour') }} AS page_deeplink_start_hour,
    {{ dbt_utils.get_url_parameter('page_url', 'endHour') }} AS page_deeplink_end_hour,
    {{ dbt_utils.get_url_parameter('page_url', 'excludeEmptyHours') }} AS page_deeplink_exclude_empty_hours,
    {{ dbt_utils.get_url_parameter('page_url', 'chartType') }} AS page_deeplink_chart_type,
    {{ dbt_utils.get_url_parameter('page_url', 'comparisonSpaces') }} AS page_deeplink_comparison_spaces,
    {{ dbt_utils.get_url_parameter('page_url', 'showPeak') }} AS page_deeplink_show_peak,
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
    portal_events p
    LEFT JOIN users u ON p.user_id = u.user_id