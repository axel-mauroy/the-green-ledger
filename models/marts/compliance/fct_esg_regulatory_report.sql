SELECT
    rule_id,
    rule_name,
    threshold,
    unit
FROM {{ ref('int_compliance_gaps') }}
