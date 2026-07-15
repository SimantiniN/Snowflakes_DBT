{% macro calculate_host_revenue(booking_amount, cleaning_fee) %}

    COALESCE({{ booking_amount }}, 0)
    + COALESCE({{ cleaning_fee }}, 0)

{% endmacro %}


{% macro calculate_platform_revenue(service_fee) %}

    COALESCE({{ service_fee }}, 0)

{% endmacro %}


{% macro calculate_customer_amount(booking_amount, cleaning_fee, service_fee) %}

    COALESCE({{ booking_amount }}, 0)
    + COALESCE({{ cleaning_fee }}, 0)
    + COALESCE({{ service_fee }}, 0)

{% endmacro %}