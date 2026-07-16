{{ config(
    materialized='incremental',
    unique_key='BOOKING_ID'
) }}

WITH avoid_duplicate_Bookings AS (

    SELECT
        BOOKING_ID,
        LISTING_ID,
        BOOKING_DATE,
        NIGHTS_BOOKED,

        BOOKING_AMOUNT,
        CLEANING_FEE,
        SERVICE_FEE,
        BOOKING_STATUS,
        CREATED_AT,

        ROW_NUMBER() OVER (
            PARTITION BY BOOKING_ID
            ORDER BY CREATED_AT DESC
        ) AS row_num

    FROM {{ ref('bronze_bookings') }}

)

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
    ) }} AS TOTAL_AMOUNT,

    BOOKING_STATUS,
    CREATED_AT

FROM avoid_duplicate_Bookings

WHERE row_num = 1

{% if is_incremental() %}

AND CREATED_AT > (
    SELECT MAX(CREATED_AT)
    FROM {{ this }}
)

{% endif %}