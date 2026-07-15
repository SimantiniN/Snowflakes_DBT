{{ config(materialized='table') }}

SELECT
    l.LISTING_ID,
    l.HOST_ID,

    -- Listing attributes
    l.PROPERTY_TYPE,
    l.ROOM_TYPE,
    l.CITY,
    l.COUNTRY,
    l.ACCOMMODATES,
    l.BEDROOMS,
    l.BATHROOMS,
    l.PRICE_PER_NIGHT,
    l.PRICE_CATEGORY,
    l.CREATED_AT AS LISTING_CREATED_AT,

    -- Host attributes
    h.HOST_NAME,
    h.HOST_SINCE,
    h.IS_SUPERHOST,
    h.RESPONSE_RATE,
    h.RESPONSE_RATE_QUALITY,
    h.HOST_PERFORMANCE_CATEGORY,
    h.CREATED_AT AS HOST_CREATED_AT

FROM {{ ref('silver_listings') }} l

LEFT JOIN {{ ref('silver_hosts') }} h
    ON l.HOST_ID = h.HOST_ID