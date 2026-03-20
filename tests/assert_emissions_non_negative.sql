/*
   Test Singulier : assert_emissions_non_negative
   Rôle : Vérifie qu'aucune ligne n'a une émission de CO2 négative.
   Niveau : Qualité des données (Pyramide de Test)
*/

SELECT
    usage_id,
    emission_kg_co2
FROM {{ ref('fct_carbon_emissions') }}
WHERE emission_kg_co2 < 0
