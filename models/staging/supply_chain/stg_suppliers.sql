SELECT
    CAST(supplier_id AS string) AS supplier_id,
    CAST(supplier_name AS string) AS supplier_name,
    CAST(sustainability_score AS numeric) AS sustainability_score,
    CAST(sector AS string) AS sector
FROM {{ ref('raw_suppliers') }}
