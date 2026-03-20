SELECT * FROM {{ ref('dim_suppliers') }} WHERE sustainability_score > 70
