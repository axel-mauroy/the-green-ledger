WITH usage AS (
    SELECT * FROM {{ ref('stg_usage') }}
),
factors AS (
    SELECT * FROM {{ ref('stg_emission_factors') }}
)

SELECT
    u.usage_id,
    u.client_id,
    u.usage_quantite,
    u.type_energie,
    u.date_evenement,
    f.emission_factor,
    u.usage_quantite * f.emission_factor AS emission_kg_co2
FROM usage u
JOIN factors f ON u.type_energie = f.energy_type
WHERE u.type_energie != 'UNKNOWN'
