WITH absences AS (
    SELECT *
    FROM {{ ref('stg_absences') }}
)

SELECT
    statut_demande,
    COUNT(absence_id) AS nombre_demandes,
    COUNT(commentaire) AS nombre_commentaires,
    ROUND(
        COUNT(commentaire) * 100.0 / COUNT(absence_id),
        2
    ) AS taux_commentaires_pct
FROM absences
GROUP BY statut_demande
