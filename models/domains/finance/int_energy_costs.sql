WITH usage AS (
    SELECT * FROM {{ ref('stg_usage') }}
),
prices AS (
    SELECT * FROM {{ ref('stg_energy_prices') }}
)

SELECT
    u.usage_id,
    u.client_id,
    u.usage_quantite,
    u.type_energie,
    u.date_evenement,
    p.price_per_unit,
    u.usage_quantite * p.price_per_unit AS cost_eur
FROM usage u
JOIN prices p ON u.type_energie = p.energy_type
