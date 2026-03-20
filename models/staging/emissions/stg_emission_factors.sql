SELECT
    CAST(energy_type AS string) AS energy_type,
    CAST(emission_factor AS numeric) AS emission_factor,
    CAST(unit AS string) AS unit
FROM {{ ref('raw_emission_factors') }}
