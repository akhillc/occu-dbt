-- test_get_url_parameters.sql

WITH events AS (
    SELECT * FROM {{ ref('test_urls') }}
)

SELECT
    page_url,
    {{ dbt_utils.get_url_parameter('page_url', 'startDate') }} AS deeplink_start_date,
    {{ dbt_utils.get_url_parameter('page_url', 'endDate') }} AS deeplink_end_date,
    {{ dbt_utils.get_url_parameter('page_url', 'daysOfWeek') }} AS deeplink_days_of_week,
    {{ dbt_utils.get_url_parameter('page_url', 'startHour') }} AS deeplink_start_hour,
    {{ dbt_utils.get_url_parameter('page_url', 'endHour') }} AS deeplink_end_hour,
    {{ dbt_utils.get_url_parameter('page_url', 'excludeEmptyHours') }} AS deeplink_exclude_empty_hours,
    {{ dbt_utils.get_url_parameter('page_url', 'chartType') }} AS deeplink_chart_type,
    {{ dbt_utils.get_url_parameter('page_url', 'comparisonSpaces') }} AS deeplink_comparison_spaces,
    {{ dbt_utils.get_url_parameter('page_url', 'showPeak') }} AS deeplink_show_peak
FROM events