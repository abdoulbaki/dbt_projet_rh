WITH employes AS (
    SELECT
        employe_id,
        departement_id,
        est_actif
    FROM {{ ref('stg_employes') }}
),

departements AS (
    SELECT
        departement_id,
        nom_departement,
        code_departement
    FROM {{ ref('stg_departements') }}
)

SELECT
    d.departement_id,
    d.nom_departement,
    d.code_departement,
    COUNT(e.employe_id) AS nombre_employes_actifs
FROM departements d
LEFT JOIN employes e
    ON d.departement_id = e.departement_id
    AND e.est_actif = TRUE
GROUP BY
    d.departement_id,
    d.nom_departement,
    d.code_departement
HAVING COUNT(e.employe_id) > 0
