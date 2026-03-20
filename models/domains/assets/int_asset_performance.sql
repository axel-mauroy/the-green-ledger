SELECT
    asset_id,
    asset_type,
    location,
    daily_yield_kwh,
    status,
    daily_yield_kwh * 0.5 AS avoided_emissions_kg_co2  -- Scalar factor for example
FROM {{ ref('stg_asset_performance') }}
WHERE status = 'Active'
