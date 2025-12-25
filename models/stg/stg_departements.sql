
WITH cleaned AS (
    SELECT
        -- Clés
        departement_id,
        
        -- Informations département nettoyées
        TRIM(nom_departement) AS nom_departement,
        UPPER(TRIM(code_departement)) AS code_departement,
        TRIM(localisation) AS localisation,
        
        -- Financier
        budget_annuel,
        ROUND(budget_annuel / 12, 2) AS budget_mensuel,
        
        -- Relations
        responsable_id,
        
        -- Dates
        date_creation,
        DATEDIFF('year', date_creation, CURRENT_DATE()) AS age_departement_annees,
        
        -- Métadonnées
        CURRENT_TIMESTAMP() AS date_chargement
        
    --FROM RH_DATABASE.RAW_DATA.DEPARTEMENTS

    FROM {{ source('raw_data_rh', 'DEPARTEMENTS') }}


    WHERE departement_id IS NOT NULL
)

SELECT * FROM cleaned