{% set configs = [

    {
        "table": "AIRBNB.SILVER.SILVER_BOOKINGS",
        "columns": "
            SILVER_bookings.BOOKING_ID,
            SILVER_bookings.LISTING_ID,
            SILVER_bookings.BOOKING_DATE,
            SILVER_bookings.NIGHTS_BOOKED,
            SILVER_bookings.BOOKING_AMOUNT,
            SILVER_bookings.CLEANING_FEE,
            SILVER_bookings.SERVICE_FEE,
            SILVER_bookings.HOST_REVENUE,
            SILVER_bookings.PLATFORM_REVENUE,
            SILVER_bookings.TOTAL_AMOUNT,
            SILVER_bookings.BOOKING_STATUS,
            SILVER_bookings.CREATED_AT
        ",
        "alias": "SILVER_bookings"
    },

    {
        "table": "AIRBNB.SILVER.SILVER_LIST_HOST",
        "columns": "
            SILVER_list_host.HOST_ID,
            SILVER_list_host.PROPERTY_TYPE,
            SILVER_list_host.ROOM_TYPE,
            SILVER_list_host.CITY,
            SILVER_list_host.COUNTRY,
            SILVER_list_host.ACCOMMODATES,
            SILVER_list_host.BEDROOMS,
            SILVER_list_host.BATHROOMS,
            SILVER_list_host.PRICE_PER_NIGHT,
            SILVER_list_host.PRICE_CATEGORY,
            SILVER_list_host.HOST_NAME,
            SILVER_list_host.HOST_SINCE,
            SILVER_list_host.IS_SUPERHOST,
            SILVER_list_host.RESPONSE_RATE,
            SILVER_list_host.RESPONSE_RATE_QUALITY,
            SILVER_list_host.HOST_PERFORMANCE_CATEGORY
        ",
        "alias": "SILVER_list_host",
        "join_condition": "SILVER_bookings.LISTING_ID = SILVER_list_host.LISTING_ID"
    }

] %}


{{ config(
    materialized='table'
) }}


SELECT

{% for config in configs %}

{{ config['columns'] }}

{% if not loop.last %},{% endif %}

{% endfor %}


FROM

{% for config in configs %}

{% if loop.first %}

{{ config['table'] }} AS {{ config['alias'] }}

{% else %}

LEFT JOIN {{ config['table'] }} AS {{ config['alias'] }}

ON {{ config['join_condition'] }}

{% endif %}

{% endfor %}