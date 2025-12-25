
WITH cleaned AS (
    SELECT
        -- Clés
        absence_id,
        employe_id,
        
        -- Type d'absence normalisé
        UPPER(TRIM(type_absence)) AS type_absence,
        CASE 
            WHEN UPPER(type_absence) LIKE '%CONG%' THEN 'CONGES'
            WHEN UPPER(type_absence) = 'MALADIE' THEN 'MALADIE'
            WHEN UPPER(type_absence) = 'FORMATION' THEN 'FORMATION'
            WHEN UPPER(type_absence) = 'RTT' THEN 'RTT'
            ELSE 'AUTRE'
        END AS categorie_absence,
        
        -- Dates
        date_debut,
        date_fin,
        date_demande,
        
        -- Durée
        nombre_jours,
        CASE 
            WHEN nombre_jours <= 3 THEN 'COURTE'
            WHEN nombre_jours <= 10 THEN 'MOYENNE'
            ELSE 'LONGUE'
        END AS duree_categorie,
        
        -- Statut
        UPPER(TRIM(statut_demande)) AS statut_demande,
        CASE 
            WHEN UPPER(statut_demande) = 'APPROUVÉE' THEN TRUE
            WHEN UPPER(statut_demande) = 'APPROUVEE' THEN TRUE
            ELSE FALSE
        END AS est_approuvee,
        
        -- Commentaire
        TRIM(commentaire) AS commentaire,
        
        -- Calculs temporels
        DATEDIFF('day', date_demande, date_debut) AS delai_demande_jours,
        
        -- Métadonnées
        CURRENT_TIMESTAMP() AS date_chargement
        
    -- FROM RH_DATABASE.RAW_DATA.ABSENCES

    FROM {{ source('raw_data_rh', 'ABSENCES') }} 


    WHERE absence_id IS NOT NULL
      AND employe_id IS NOT NULL
      AND date_debut IS NOT NULL
      AND date_fin IS NOT NULL
)

SELECT * FROM cleaned