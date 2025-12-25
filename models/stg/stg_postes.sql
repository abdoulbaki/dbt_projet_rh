
WITH cleaned AS (
    SELECT
        -- Clés
        poste_id,
        
        -- Informations poste nettoyées
        TRIM(titre_poste) AS titre_poste,
        UPPER(TRIM(niveau)) AS niveau,
        
        -- Salaires
        salaire_min,
        salaire_max,
        ROUND((salaire_min + salaire_max) / 2, 2) AS salaire_median,
        salaire_max - salaire_min AS ecart_salarial,
        
        -- Descriptions
        TRIM(description) AS description,
        TRIM(competences_requises) AS competences_requises,
        
        -- Classification niveau
        CASE 
            WHEN UPPER(niveau) = 'EXECUTIVE' THEN 5
            WHEN UPPER(niveau) = 'MANAGER' THEN 4
            WHEN UPPER(niveau) = 'SENIOR' THEN 3
            WHEN UPPER(niveau) = 'MID' THEN 2
            WHEN UPPER(niveau) IN ('JUNIOR', 'INTERN') THEN 1
            ELSE 0
        END AS niveau_ordre,
        
        -- Métadonnées
        CURRENT_TIMESTAMP() AS date_chargement
        
    --FROM RH_DATABASE.RAW_DATA.POSTES

    FROM {{ source('raw_data_rh', 'POSTES') }}


    WHERE poste_id IS NOT NULL
)

SELECT * FROM cleaned