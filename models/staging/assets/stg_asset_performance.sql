SELECT
    CAST(asset_id AS string) AS asset_id,
    CAST(asset_type AS string) AS asset_type,
    CAST(location AS string) AS location,
    CAST(daily_yield_kwh AS numeric) AS daily_yield_kwh,
    CAST(status AS string) AS status
FROM {{ ref('raw_asset_performance') }}
