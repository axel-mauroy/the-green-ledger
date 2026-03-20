SELECT
    usage_id,
    client_id,
    date_evenement,
    type_energie,
    usage_quantite,
    cost_eur
FROM {{ ref('int_energy_costs') }}
