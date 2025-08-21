-- models/intermediate/product/int_customer_grouping_facts.sql

with groupings as (
    select
        *
    from {{ ref('stg_occurds1__groupings_fa_view') }}
),

waitz_sublocations as (
    select
        *
    from {{ ref('stg_occurds1__waitz_sublocations') }}
),

waitz_locations as (
	select
		*
	from {{ ref('stg_occurds1__waitz_locations') }}
),

zones_fa_view as (
	select
		*
	from {{ ref('stg_occurds1__zones_fa_view') }}
),

api_keys as (
	select
		*
	from {{ ref('stg_occurds1__api_keys') }}
)


SELECT	
	g.customer_id,
	g.customer_name,
	count(distinct(g.id)) as count_total_groupings,
	count(distinct(case when g.grouping_status NOT IN ('INACTIVE', 'SETUP') then g.id else null end)) as count_active_groupings,
	count(distinct(g.zone_id)) as count_total_zones,
	count(distinct(case when z.status_name = 'Active' then z.id else null end)) as count_active_zones,
	count(distinct(case when g.occupancy = 1 and g.grouping_status NOT IN ('INACTIVE', 'SETUP') then g.id else null end)) as count_active_occupancy_groupings,
	count(distinct(case when g.visitorship = 1 and g.grouping_status NOT IN ('INACTIVE', 'SETUP') then g.id else null end)) as count_active_visitorship_groupings,
	count(distinct(case when g.dwelltime = 1 and g.grouping_status NOT IN ('INACTIVE', 'SETUP') then g.id else null end)) as count_active_dwelltime_groupings,
	count(distinct(case when g.grouping_status NOT IN ('INACTIVE', 'SETUP') then l.id else null end)) as count_waitz_locations,
	count(distinct(a.id)) as count_api_keys
	
	
FROM	
	groupings g
	LEFT JOIN waitz_sublocations sl on g.id = sl.group_id
	LEFT JOIN waitz_locations l ON sl.location_id = l.id
	LEFT JOIN zones_fa_view z ON g.zone_id = z.id
	LEFT JOIN api_keys a ON g.id = a.group_id
	
GROUP BY	
	1,2