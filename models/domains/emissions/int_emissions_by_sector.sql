SELECT
    sector,
    SUM(emission_kg_co2) AS total_emissions_kg_co2
FROM {{ ref('int_emissions_calculated') }} e
JOIN {{ ref('stg_suppliers') }} s ON 1=1 -- Dummy join for example
GROUP BY 1
