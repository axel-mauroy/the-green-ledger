SELECT
    asset_id,
    asset_type,
    location,
    daily_yield_kwh,
    status,
    avoided_emissions_kg_co2
FROM {{ ref('int_asset_performance') }}
