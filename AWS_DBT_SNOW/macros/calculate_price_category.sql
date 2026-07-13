{% macro calculate_price_category(price_column) %}

CASE
    WHEN {{ price_column }} < 100 THEN 'Low_Budget'
    WHEN {{ price_column }} BETWEEN 100 AND 300 THEN 'Medium_Budget'
    ELSE 'High_Budget'
END

{% endmacro %}