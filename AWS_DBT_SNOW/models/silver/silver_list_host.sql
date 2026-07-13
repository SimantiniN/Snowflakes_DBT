-- silver_listing_host.sql

{{ config(materialized='table') }}

SELECT
    l.LISTING_ID,
    l.PROPERTY_TYPE,
    l.PRICE_PER_NIGHT,
    l.PRICE_CATEGORY,
    l.CITY,
    h.HOST_ID,
    h.HOST_NAME,
    h.HOST_SINCE,
    h.IS_SUPERHOST
FROM {{ ref('silver_listings') }} l
LEFT JOIN {{ ref('silver_hosts') }} h
    ON l.HOST_ID = h.HOST_ID