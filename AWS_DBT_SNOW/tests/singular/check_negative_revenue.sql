SELECT *

FROM {{ ref('silver_bookings') }}

WHERE TOTAL_AMOUNT < 0