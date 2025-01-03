-- models/marts/monthy_active_users.sql

with mau as (
    select
        *
    from {{ ref('int_portal_usage_by_customer') }}  -- Referencing the intermediate model for portal usage by customer
)


SELECT
	date_part('month', mau.collector_tstamp) AS month,
	mau.customer_name,
	count(distinct(mau.customer_id)) AS count_customers,
	count(distinct(mau.user_id)) AS count_users,
	count(distinct(mau.domain_sessionid)) AS count_sessions,
	count(distinct CASE WHEN mau.se_category = 'export_data' AND mau.se_action = 'click' THEN mau.customer_id ELSE NULL END) AS count_customers_who_click_export,
	count(distinct CASE WHEN mau.se_category = 'export_data' AND mau.se_action = 'submit' THEN mau.customer_id ELSE NULL END) AS count_customers_who_submit_export,
	count(distinct CASE WHEN mau.event = 'page_view' THEN mau.event_id ELSE NULL END) AS count_page_views
	
FROM
	mau
	
WHERE
	mau.is_internal_user_yesno = FALSE
	AND mau.collector_tstamp > '2024-07-01'

GROUP BY
	1,2
	
ORDER BY
	1,2