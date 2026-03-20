SELECT
    CAST(energy_type AS string) AS energy_type,
    CAST(price_per_unit AS numeric) AS price_per_unit,
    CAST(currency AS string) AS currency,
    CAST(effective_date AS date) AS effective_date
FROM {{ ref('raw_energy_prices') }}
