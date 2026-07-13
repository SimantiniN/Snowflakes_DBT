{{ config(
    materialized='incremental',
    unique_key='HOST_ID'
) }}

SELECT 

    HOST_ID,

    REPLACE(TRIM(HOST_NAME), ' ', '_') AS HOST_NAME,

    HOST_SINCE,

    IS_SUPERHOST,

    RESPONSE_RATE,

    CASE 
        WHEN RESPONSE_RATE >= 95 THEN 'Very Good'
        WHEN RESPONSE_RATE >= 80 THEN 'Good'
        WHEN RESPONSE_RATE >= 60 THEN 'Fair'
        ELSE 'Poor'
    END AS RESPONSE_RATE_QUALITY,

    CASE
        WHEN IS_SUPERHOST = TRUE 
             AND RESPONSE_RATE >= 95 
            THEN 'Top Performing Host'

        WHEN IS_SUPERHOST = TRUE 
            THEN 'Superhost'

        WHEN RESPONSE_RATE >= 95 
            THEN 'Highly Responsive Host'

        ELSE 'Standard Host'
    END AS HOST_PERFORMANCE_CATEGORY,

    CREATED_AT

FROM {{ ref('bronze_hosts') }}

{% if is_incremental() %}

WHERE CREATED_AT > (
    SELECT MAX(CREATED_AT)
    FROM {{ this }}
)

{% endif %}