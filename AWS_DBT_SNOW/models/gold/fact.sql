{% set configs = 
{
    "table": ref('gold_booking_details'),
    "columns": "
        BOOKING_ID,
        LISTING_ID,
        HOST_ID,

        BOOKING_AMOUNT,
        NIGHTS_BOOKED,
        CLEANING_FEE,
        SERVICE_FEE,
        HOST_REVENUE,
        PLATFORM_REVENUE,
        TOTAL_AMOUNT,

       

        PRICE_PER_NIGHT,
        ACCOMMODATES,
        BEDROOMS,
        BATHROOMS,

        RESPONSE_RATE
        
    ",
    "alias": "GOLD_BOOKING_DETAILS"
}
%}


SELECT

{{ configs['columns'] }}

FROM {{ configs['table'] }} AS {{ configs['alias'] }}