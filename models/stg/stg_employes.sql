WITH cleaned AS (
    SELECT
        -- Clés
        employe_id,
        
        -- Informations personnelles nettoyées
        TRIM(UPPER(prenom)) AS prenom,
        TRIM(UPPER(nom)) AS nom,
        LOWER(TRIM(email)) AS email,
        REGEXP_REPLACE(telephone, '[^0-9]', '') AS telephone_clean,
        
        -- Dates
        date_embauche,
        DATEDIFF('day', date_embauche, CURRENT_DATE()) AS anciennete_jours,
        DATEDIFF('year', date_embauche, CURRENT_DATE()) AS anciennete_annees,
        
        -- Relations
        departement_id,
        poste_id,
        manager_id,
        
        -- Financier
        salaire_annuel,
        ROUND(salaire_annuel / 12, 2) AS salaire_mensuel,
        
        -- Statut
        UPPER(TRIM(statut)) AS statut,
        CASE 
            WHEN UPPER(statut) = 'ACTIF' THEN TRUE 
            ELSE FALSE 
        END AS est_actif,
        
        -- Métadonnées
        CURRENT_TIMESTAMP() AS date_chargement
        
    --FROM RH_DATABASE.RAW_DATA.EMPLOYES

    FROM {{ source('raw_data_rh', 'EMPLOYES') }}

    WHERE employe_id IS NOT NULL
)

SELECT * FROM cleaned