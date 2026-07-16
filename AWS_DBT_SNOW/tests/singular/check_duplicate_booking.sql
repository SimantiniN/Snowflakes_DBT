SELECT 
    BOOKING_ID,
    COUNT(*) AS duplicate_count

FROM {{ ref('silver_bookings') }}

GROUP BY BOOKING_ID

HAVING COUNT(*) > 1