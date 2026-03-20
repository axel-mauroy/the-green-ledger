SELECT
    supplier_id,
    supplier_name,
    sustainability_score,
    sector,
    CASE 
        WHEN sustainability_score >= 80 THEN 'Gold'
        WHEN sustainability_score >= 60 THEN 'Silver'
        ELSE 'Bronze'
    END AS sustainability_tier
FROM {{ ref('stg_suppliers') }}
