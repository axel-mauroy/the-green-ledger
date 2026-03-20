/*
   Modèle Fact : fct_carbon_emissions
   Rôle : Calcul final de l'empreinte carbone par usage.
   Pattern : Domain-Integrated Mart (Data Contract)
*/

WITH usage_data AS (
    SELECT * FROM {{ ref('int_usage_prepared') }}
)

SELECT
    usage_id,
    client_id,
    date_evenement,
    type_energie,
    usage_quantite,
    /* 🚀 Appel de la macro du domaine renforcée */
    {{ calculate_carbon_emission('usage_quantite', 'type_energie') }} AS emission_kg_co2
FROM usage_data
