-- AWE_DBT_SNOW/models/gold/ephemeral/ephemeral_bookings.sql
{{
  config(
    materialized = 'ephemeral',
    )
}}

WITH bookings AS 
(
    SELECT 
        BOOKING_ID,
        BOOKING_DATE,
        BOOKING_STATUS,
        CREATED_AT
    FROM 
        {{ ref('gold_booking_details') }}
)
SELECT * FROM bookings