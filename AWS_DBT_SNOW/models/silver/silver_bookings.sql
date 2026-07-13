
{{ config(
    materialized='incremental',
    unique_key='BOOKING_ID'
) }}

SELECT
    BOOKING_ID,
    LISTING_ID,
    BOOKING_DATE,
    NIGHTS_BOOKED,

    BOOKING_AMOUNT,
    CLEANING_FEE,
    SERVICE_FEE,

    {{ calculate_host_revenue(
        'BOOKING_AMOUNT',
        'CLEANING_FEE'
    ) }} AS HOST_REVENUE,

    {{ calculate_platform_revenue(
        'SERVICE_FEE'
    ) }} AS PLATFORM_REVENUE,

    {{ calculate_customer_amount(
        'BOOKING_AMOUNT',
        'CLEANING_FEE',
        'SERVICE_FEE'
    ) }} AS TOTAL_CUSTOMER_AMOUNT,

    BOOKING_STATUS,
    CREATED_AT

FROM {{ ref('bronze_bookings') }}

{% if is_incremental() %}

WHERE CREATED_AT >= (
    SELECT MAX(CREATED_AT)
    FROM {{ this }}
)

{% endif %}


{# {{ config(
    materialized='incremental',
    unique_key='BOOKING_ID'
) }}

SELECT 
    BOOKING_ID,
    LISTING_ID,
    BOOKING_DATE,
    {{ calculate_booking_amount('NIGHTS_BOOKED', 'BOOKING_AMOUNT',2) }} AS TOTAL_AMOUNT,
    SERVICE_FEE, 
    CLEANING_FEE, 
    BOOKING_STATUS,
    CREATED_AT

FROM {{ ref('bronze_bookings') }}

{% if is_incremental() %}

where CREATED_AT >= (
    select max(CREATED_AT)
    from {{ this }}
)

{% endif %} #}

