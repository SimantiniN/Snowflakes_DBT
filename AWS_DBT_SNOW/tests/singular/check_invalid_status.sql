SELECT *

FROM {{ ref('silver_bookings') }}

WHERE UPPER(TRIM(BOOKING_STATUS)) NOT IN 
(
    'CONFIRMED',
    'CANCELLED',
    'COMPLETED'
)