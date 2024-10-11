-- models/staging/occurds1/stg_occurds1__users_trf.sql

with customers as (
    select
        id as customer_id,
        name as customer_name,
        created_datetime as customer_created_tstamp
    from {{ ref('stg_occurds1__customers') }}  -- Referencing the staging model for customers
),

users as (
    select
        id as user_id,
        email,
        user_type,
        first_name,
        last_name,
        first_name || ' ' || last_name AS full_name,
        department,
        title,
        created_by as created_by_user_id,
        permissions_set_by AS permissions_set_by_user_id,
        deactivated_by AS deactivated_by_user_id,
        customer_id,
        last_login AS last_login_tstamp,
        deleted_datetime as user_deleted_tstamp,
        --coalesce(deleted_datetime, '1970-01-01 00:00:00') as user_deleted_tstamp,
        created_datetime AS user_created_tstamp,
        case when customer_id IN (1, 2, 95)
            OR email LIKE '%occuspace%'
            OR email LIKE '%test%'
            OR email LIKE '%rau%'
            OR email LIKE '%rogstad%'
            OR email LIKE '%dono%'
            OR email LIKE '%demo%'
            THEN 'yes' ELSE 'no' END AS is_internal_user_yesno
    from {{ ref('stg_occurds1__users') }}  -- Referencing the staging model for users
)

select
    u.user_id,
    c.customer_id,
    c.customer_name,
    u.is_internal_user_yesno::bool,
    u.user_created_tstamp,
    c.customer_created_tstamp,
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
    u.user_deleted_tstamp

from 
    users u
    left join customers c on u.customer_id = c.customer_id