SELECT
    usage_id,
    client_id,
    date_evenement,
    type_energie,
    usage_quantite,
    emission_kg_co2
FROM {{ ref('int_emissions_calculated') }}
