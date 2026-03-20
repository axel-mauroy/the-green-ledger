SELECT
    supplier_id,
    supplier_name,
    sustainability_score,
    sector,
    sustainability_tier
FROM {{ ref('int_vendor_sustainability') }}
