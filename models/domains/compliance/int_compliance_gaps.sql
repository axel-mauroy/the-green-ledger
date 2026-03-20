SELECT
    r.rule_id,
    r.rule_name,
    r.threshold,
    r.unit
FROM {{ ref('stg_compliance_rules') }} r
