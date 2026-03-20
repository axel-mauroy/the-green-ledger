/*
   Modèle Intermediate : int_usage_prepared
   Rôle : Filtrage des données "UNKNOWN" et préparation avant calcul.
   Pattern : Reusable Transformation Logic
*/

WITH staging_usage AS (
    SELECT * FROM {{ ref('stg_usage') }}
)

SELECT
    usage_id,
    client_id,
    usage_quantite,
    type_energie,
    date_evenement
FROM staging_usage
WHERE type_energie != 'UNKNOWN'
  AND usage_quantite >= 0
