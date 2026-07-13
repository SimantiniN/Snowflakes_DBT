

{% macro generate_schema_name(custom_schema_name, node) -%}

    {%- set default_schema = target.schema -%}

    {%- if custom_schema_name is none -%}

        {{ default_schema }}

    {%- else -%}

        {# Default behavior: {{ default_schema }}_{{ custom_schema_name | trim }} #}
        {{ custom_schema_name | trim }}

        {# This gives only schema name BRONZE, not DBT_SCHEMA_BRONZE #}

    {%- endif -%}

{%- endmacro %}
      
      

{#  https://docs.getdbt.com/docs/build/custom-schemas?version=2.0&name=Fusion #}