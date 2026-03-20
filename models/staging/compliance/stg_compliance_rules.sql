SELECT
    CAST(rule_id AS string) AS rule_id,
    CAST(rule_name AS string) AS rule_name,
    CAST(threshold AS numeric) AS threshold,
    CAST(unit AS string) AS unit
FROM {{ ref('raw_compliance_rules') }}
