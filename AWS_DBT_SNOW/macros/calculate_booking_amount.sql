{% macro calculate_host_revenue(booking_amount, cleaning_fee) %}

    {{ booking_amount }} + {{ cleaning_fee }}

{% endmacro %}


{% macro calculate_platform_revenue(service_fee) %}

    {{ service_fee }}

{% endmacro %}


{% macro calculate_customer_amount(booking_amount, cleaning_fee, service_fee) %}

    {{ booking_amount }} 
    + {{ cleaning_fee }} 
    + {{ service_fee }}

{% endmacro %}

{# {% macro calculate_booking_amount(x,y,precision) %}
    round({{ x }} * {{y }},{{precision}})::numeric(10, {{precision}})
{% endmacro %} #}