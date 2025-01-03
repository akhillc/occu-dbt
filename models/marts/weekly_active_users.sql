-- models/marts/weekly_active_users.sql

with wau as (
    select
        *
    from {{ ref('int_portal_usage_by_customer') }}  -- Referencing the intermediate model for portal usage by customer
)


SELECT
	date_part('week', wau.collector_tstamp) as week,
	wau.customer_name,
	count(distinct(wau.customer_id)) AS count_customers,
	count(distinct(wau.user_id)) AS count_users,
	count(distinct(wau.domain_sessionid)) AS count_sessions,
	count(distinct CASE WHEN wau.se_category = 'export_data' AND wau.se_action = 'click' THEN wau.customer_id ELSE NULL END) AS count_customers_who_click_export,
	count(distinct CASE WHEN wau.se_category = 'export_data' AND wau.se_action = 'submit' THEN wau.customer_id ELSE NULL END) AS count_customers_who_submit_export,
	count(distinct CASE WHEN wau.event = 'page_view' THEN wau.event_id ELSE NULL END) AS count_page_views
	
FROM
	wau
	
WHERE
	wau.is_internal_user_yesno = FALSE
	AND wau.collector_tstamp > '2024-07-01'

GROUP BY
	1,2
	
ORDER BY
	1,2