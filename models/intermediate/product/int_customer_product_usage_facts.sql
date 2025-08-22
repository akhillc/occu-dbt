-- models/intermediate/product/int_customer_product_usage_facts.sql

with portal_events as (
    select
        *
    from {{ ref('int_portal_usage_by_customer') }}
)


SELECT	
	p.customer_id,
	p.customer_name,
	p.user_id,
	p.first_name || ' ' || p.last_name AS user_name,
	p.collector_tstamp::timestamp::date AS usage_date,
	count(distinct case when p.event = 'page_view' and p.data_product_viewed IN ('occupancy', 'visitors', 'dwell-time', 'live-data') then event_id else null end) as count_data_product_views,
	count(distinct case when p.event = 'page_view' and p.data_product_viewed = 'live-data' then event_id else null end) as count_live_data_views,
	count(distinct case when p.event = 'page_view' and p.data_product_viewed = 'occupancy' then event_id else null end) as count_occupancy_data_views,
	count(distinct case when p.event = 'page_view' and p.data_product_viewed = 'visitors' then event_id else null end) as count_visitors_data_views,
	count(distinct case when p.event = 'page_view' and p.data_product_viewed = 'dwell-time' then event_id else null end) as count_dwell_time_data_views
	
FROM	
	portal_events p
	
WHERE	
	is_internal_user_yesno = FALSE
	AND (p.page_sub_path IN ('occupancy', 'visitors', 'dwell-time') OR p.page_path = 'live-data')
	
GROUP BY	
	1,2,3,4,5
	
ORDER BY	
	1,5