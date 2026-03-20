/*
   Modèle Staging : stg_usage
   Rôle : Nettoyage, Renommage et Cast des données sources.
   Pattern : Source-Agnostic Staging
*/

WITH source AS (
    SELECT * FROM {{ ref('raw_usage') }}
)

SELECT
    CAST(id AS string) AS usage_id,
    CAST(client_id AS string) AS client_id,
    CAST(usage_value AS numeric) AS usage_quantite,
    CAST(factor_type AS string) AS type_energie,
    CAST(event_date AS date) AS date_evenement
FROM source
