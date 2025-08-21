{% macro date_difference(start_date, end_date, date_part) %}
    case 
        when {{ start_date }} is null or {{ end_date }} is null then null
        else
            date_diff({{ start_date }}, {{ end_date }}, {{ date_part }})
    end
{% endmacro %}