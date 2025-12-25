WITH absences AS (
    SELECT
        absence_id,
        CASE
            WHEN UPPER(commentaire) LIKE '%VACANCE%' THEN 'VACANCES'
            WHEN UPPER(commentaire) LIKE '%CONG%' THEN 'CONGES'
            WHEN UPPER(commentaire) LIKE '%GRIP%' THEN 'MALADIE'
            WHEN UPPER(commentaire) LIKE '%MALAD%' THEN 'MALADIE'
            ELSE 'AUTRE'
        END AS motif_absence
    FROM {{ ref('stg_absences') }}
    WHERE commentaire IS NOT NULL
      AND commentaire <> ''
)

SELECT
    motif_absence,
    COUNT(absence_id) AS nombre_absences
FROM absences
GROUP BY motif_absence
