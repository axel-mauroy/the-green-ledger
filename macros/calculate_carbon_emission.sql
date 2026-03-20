{% macro calculate_carbon_emission(usage_col, factor_type_col) %}
    /*
       Macro du Domaine : Calcul de l'empreinte carbone (kg CO2)
       Pattern : Hardened Domain Logic (NULL-safe & Type-safe)
       Auteurs : Data Engineering Craftsmanship Reference Project
    */
    CASE 
        WHEN COALESCE({{ factor_type_col }}, 'UNKNOWN') = 'ELECTRICITY' 
            THEN COALESCE({{ usage_col }}, 0) * 0.50
        WHEN COALESCE({{ factor_type_col }}, 'UNKNOWN') = 'FUEL' 
            THEN COALESCE({{ usage_col }}, 0) * 2.50
        WHEN COALESCE({{ factor_type_col }}, 'UNKNOWN') = 'GAS' 
            THEN COALESCE({{ usage_col }}, 0) * 2.00
        ELSE 0
    END
{% endmacro %}
