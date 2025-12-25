-- =====================================================
Ce projet a pour but la prise en main de dbt. Dans ce dernier, vous verrez les étapes nécessaires à la réalisation d’un projet dbt. Vous devriez créer un compte Snowflake, gratuit pendant 30 jours. La base de données que nous allons utiliser est inspirée de la gestion des données RH. Les tables sont générées par IA.
-- =====================================================


-- ======================================================
-- SCRIPT DE CRÉATION BASE DE DONNÉES RH SNOWFLAKE
-- =====================================================

-- 1. CRÉATION DU WAREHOUSE
CREATE WAREHOUSE IF NOT EXISTS DBT_WH
    WITH WAREHOUSE_SIZE = 'XSMALL'
    AUTO_SUSPEND = 300
    AUTO_RESUME = TRUE
    INITIALLY_SUSPENDED = TRUE;

-- 2. CRÉATION DE LA BASE DE DONNÉES
CREATE DATABASE IF NOT EXISTS RH_DATABASE;

-- 3. UTILISATION DE LA BASE DE DONNÉES
USE DATABASE RH_DATABASE;

-- 4. CRÉATION DU SCHÉMA
CREATE SCHEMA IF NOT EXISTS RAW_DATA;

-- 5. UTILISATION DU SCHÉMA
USE SCHEMA RAW_DATA;

-- 6. UTILISATION DU WAREHOUSE
USE WAREHOUSE DBT_WH;

-- =====================================================
-- CRÉATION DES TABLES
-- =====================================================

-- TABLE 1: EMPLOYES
CREATE OR REPLACE TABLE EMPLOYES (
    employe_id INTEGER PRIMARY KEY,
    prenom VARCHAR(50),
    nom VARCHAR(50),
    email VARCHAR(100),
    telephone VARCHAR(20),
    date_embauche DATE,
    departement_id INTEGER,
    poste_id INTEGER,
    manager_id INTEGER,
    salaire_annuel DECIMAL(10,2),
    statut VARCHAR(20)
);

-- TABLE 2: DEPARTEMENTS
CREATE OR REPLACE TABLE DEPARTEMENTS (
    departement_id INTEGER PRIMARY KEY,
    nom_departement VARCHAR(100),
    code_departement VARCHAR(10),
    localisation VARCHAR(100),
    budget_annuel DECIMAL(12,2),
    responsable_id INTEGER,
    date_creation DATE
);

-- TABLE 3: POSTES
CREATE OR REPLACE TABLE POSTES (
    poste_id INTEGER PRIMARY KEY,
    titre_poste VARCHAR(100),
    niveau VARCHAR(20),
    salaire_min DECIMAL(10,2),
    salaire_max DECIMAL(10,2),
    description TEXT,
    competences_requises VARCHAR(500)
);

-- TABLE 4: ABSENCES
CREATE OR REPLACE TABLE ABSENCES (
    absence_id INTEGER PRIMARY KEY,
    employe_id INTEGER,
    type_absence VARCHAR(50),
    date_debut DATE,
    date_fin DATE,
    nombre_jours INTEGER,
    statut_demande VARCHAR(20),
    date_demande DATE,
    commentaire VARCHAR(500)
);

-- =====================================================
-- INSERTION DES DONNÉES - DEPARTEMENTS
-- =====================================================

INSERT INTO DEPARTEMENTS VALUES
(1, 'Ressources Humaines', 'RH', 'Paris', 500000, NULL, '2020-01-15'),
(2, 'Informatique', 'IT', 'Paris', 1200000, NULL, '2020-01-15'),
(3, 'Finance', 'FIN', 'Paris', 800000, NULL, '2020-01-15'),
(4, 'Marketing', 'MKT', 'Lyon', 600000, NULL, '2020-02-01'),
(5, 'Ventes', 'VEN', 'Lyon', 900000, NULL, '2020-02-01'),
(6, 'Production', 'PROD', 'Lille', 1500000, NULL, '2020-03-01'),
(7, 'Recherche et Développement', 'R&D', 'Toulouse', 2000000, NULL, '2020-03-15'),
(8, 'Service Client', 'SC', 'Bordeaux', 450000, NULL, '2020-04-01'),
(9, 'Qualité', 'QUAL', 'Nantes', 350000, NULL, '2020-04-15'),
(10, 'Logistique', 'LOG', 'Marseille', 700000, NULL, '2020-05-01'),
(11, 'Achats', 'ACH', 'Paris', 400000, NULL, '2020-05-15'),
(12, 'Communication', 'COM', 'Paris', 300000, NULL, '2020-06-01'),
(13, 'Juridique', 'JUR', 'Paris', 550000, NULL, '2020-06-15'),
(14, 'Formation', 'FORM', 'Lyon', 250000, NULL, '2020-07-01'),
(15, 'Sécurité', 'SEC', 'Lille', 200000, NULL, '2020-07-15'),
(16, 'Innovation', 'INNO', 'Toulouse', 800000, NULL, '2020-08-01'),
(17, 'Data Science', 'DATA', 'Paris', 1000000, NULL, '2021-01-01'),
(18, 'Design', 'DES', 'Paris', 400000, NULL, '2021-02-01'),
(19, 'Relations Publiques', 'RP', 'Paris', 350000, NULL, '2021-03-01'),
(20, 'Comptabilité', 'COMPTA', 'Paris', 450000, NULL, '2021-04-01'),
(21, 'Contrôle de Gestion', 'CG', 'Paris', 500000, NULL, '2021-05-01'),
(22, 'Export', 'EXP', 'Lyon', 600000, NULL, '2021-06-01'),
(23, 'SAV', 'SAV', 'Bordeaux', 300000, NULL, '2021-07-01'),
(24, 'Maintenance', 'MAINT', 'Lille', 400000, NULL, '2021-08-01'),
(25, 'Environnement', 'ENV', 'Nantes', 250000, NULL, '2021-09-01'),
(26, 'RSE', 'RSE', 'Paris', 200000, NULL, '2021-10-01'),
(27, 'E-commerce', 'ECOM', 'Paris', 700000, NULL, '2022-01-01'),
(28, 'BI Analytics', 'BI', 'Paris', 600000, NULL, '2022-03-01'),
(29, 'Partenariats', 'PART', 'Lyon', 350000, NULL, '2022-06-01'),
(30, 'Stratégie', 'STRAT', 'Paris', 400000, NULL, '2022-09-01');

-- =====================================================
-- INSERTION DES DONNÉES - POSTES 
-- =====================================================

INSERT INTO POSTES VALUES
(1, 'Directeur Général', 'Executive', 120000, 200000, 'Direction générale de l''entreprise', 'Leadership, Stratégie, Management'),
(2, 'Directeur RH', 'Executive', 80000, 120000, 'Direction des ressources humaines', 'GRH, Droit social, Management'),
(3, 'Responsable Recrutement', 'Manager', 50000, 70000, 'Gestion du recrutement', 'Sourcing, Entretien, ATS'),
(4, 'Développeur Senior', 'Senior', 55000, 75000, 'Développement logiciel', 'Python, SQL, Git'),
(5, 'Développeur Junior', 'Junior', 35000, 45000, 'Développement logiciel', 'Java, JavaScript, Bases de données'),
(6, 'Data Engineer', 'Senior', 60000, 80000, 'Ingénierie des données', 'ETL, dbt, Snowflake, Python'),
(7, 'Analyste Financier', 'Mid', 45000, 60000, 'Analyse financière', 'Excel, Modélisation, Reporting'),
(8, 'Contrôleur de Gestion', 'Mid', 48000, 65000, 'Contrôle budgétaire', 'Comptabilité analytique, SAP'),
(9, 'Responsable Marketing', 'Manager', 55000, 75000, 'Stratégie marketing', 'Marketing digital, Analytics, CRM'),
(10, 'Chef de Projet Digital', 'Mid', 50000, 68000, 'Gestion projets digitaux', 'Agile, Scrum, Product Management'),
(11, 'Commercial Senior', 'Senior', 45000, 70000, 'Développement commercial', 'Vente, Négociation, CRM'),
(12, 'Business Developer', 'Mid', 42000, 58000, 'Développement affaires', 'Prospection, Networking, Pitch'),
(13, 'Ingénieur Production', 'Senior', 52000, 72000, 'Gestion de production', 'Lean, Six Sigma, ERP'),
(14, 'Technicien Qualité', 'Mid', 38000, 50000, 'Contrôle qualité', 'ISO 9001, Tests, Documentation'),
(15, 'Chercheur R&D', 'Senior', 58000, 78000, 'Recherche et innovation', 'Méthodologie recherche, Expérimentation'),
(16, 'Chef de Projet R&D', 'Manager', 62000, 82000, 'Gestion projets R&D', 'Innovation, Budget, Coordination'),
(17, 'Conseiller Client', 'Junior', 28000, 38000, 'Support client', 'Communication, CRM, Patience'),
(18, 'Responsable Service Client', 'Manager', 48000, 65000, 'Management équipe SC', 'Management, KPI, Satisfaction client'),
(19, 'Responsable Logistique', 'Manager', 50000, 68000, 'Gestion supply chain', 'SCM, WMS, Optimisation'),
(20, 'Acheteur', 'Mid', 42000, 56000, 'Gestion achats', 'Négociation, Sourcing, Contrats'),
(21, 'Chargé de Communication', 'Mid', 38000, 52000, 'Communication interne/externe', 'Rédaction, Réseaux sociaux, Événementiel'),
(22, 'Juriste', 'Mid', 45000, 62000, 'Conseil juridique', 'Droit des affaires, Contrats, Conformité'),
(23, 'Formateur', 'Mid', 40000, 55000, 'Formation professionnelle', 'Pédagogie, E-learning, Évaluation'),
(24, 'Agent de Sécurité', 'Junior', 26000, 32000, 'Sécurité des locaux', 'Surveillance, Premiers secours'),
(25, 'Data Scientist', 'Senior', 65000, 90000, 'Science des données', 'Machine Learning, Python, Statistics'),
(26, 'Designer UX/UI', 'Mid', 45000, 62000, 'Design interface utilisateur', 'Figma, Prototypage, User research'),
(27, 'Comptable', 'Mid', 38000, 50000, 'Comptabilité générale', 'Comptabilité, Déclarations fiscales'),
(28, 'Chef de Projet', 'Manager', 52000, 70000, 'Gestion de projets', 'PMP, Agile, Budget'),
(29, 'Assistant RH', 'Junior', 30000, 38000, 'Support RH', 'Administration, Paie, SIRH'),
(30, 'Stagiaire', 'Intern', 600, 1200, 'Stage découverte', 'Motivation, Apprentissage');

-- =====================================================
-- INSERTION DES DONNÉES - EMPLOYES
-- =====================================================

INSERT INTO EMPLOYES VALUES
(1, 'Sophie', 'Martin', 'sophie.martin@entreprise.fr', '0601020304', '2020-01-15', 1, 2, NULL, 95000, 'Actif'),
(2, 'Thomas', 'Bernard', 'thomas.bernard@entreprise.fr', '0602030405', '2020-02-01', 1, 3, 1, 58000, 'Actif'),
(3, 'Marie', 'Dubois', 'marie.dubois@entreprise.fr', '0603040506', '2020-03-15', 2, 4, NULL, 68000, 'Actif'),
(4, 'Lucas', 'Robert', 'lucas.robert@entreprise.fr', '0604050607', '2020-04-01', 2, 5, 3, 42000, 'Actif'),
(5, 'Emma', 'Richard', 'emma.richard@entreprise.fr', '0605060708', '2020-05-10', 2, 6, 3, 72000, 'Actif'),
(6, 'Antoine', 'Petit', 'antoine.petit@entreprise.fr', '0606070809', '2020-06-01', 3, 7, NULL, 54000, 'Actif'),
(7, 'Léa', 'Durand', 'lea.durand@entreprise.fr', '0607080910', '2020-07-15', 3, 8, 6, 56000, 'Actif'),
(8, 'Hugo', 'Leroy', 'hugo.leroy@entreprise.fr', '0608091011', '2020-08-01', 4, 9, NULL, 64000, 'Actif'),
(9, 'Chloé', 'Moreau', 'chloe.moreau@entreprise.fr', '0609101112', '2020-09-10', 4, 10, 8, 58000, 'Actif'),
(10, 'Gabriel', 'Simon', 'gabriel.simon@entreprise.fr', '0610111213', '2020-10-01', 5, 11, NULL, 62000, 'Actif'),
(11, 'Camille', 'Laurent', 'camille.laurent@entreprise.fr', '0611121314', '2020-11-05', 5, 12, 10, 48000, 'Actif'),
(12, 'Arthur', 'Lefebvre', 'arthur.lefebvre@entreprise.fr', '0612131415', '2021-01-10', 6, 13, NULL, 65000, 'Actif'),
(13, 'Manon', 'Roux', 'manon.roux@entreprise.fr', '0613141516', '2021-02-01', 6, 14, 12, 44000, 'Actif'),
(14, 'Louis', 'Fournier', 'louis.fournier@entreprise.fr', '0614151617', '2021-03-15', 7, 15, NULL, 70000, 'Actif'),
(15, 'Sarah', 'Girard', 'sarah.girard@entreprise.fr', '0615161718', '2021-04-01', 7, 16, 14, 75000, 'Actif'),
(16, 'Nathan', 'Bonnet', 'nathan.bonnet@entreprise.fr', '0616171819', '2021-05-10', 8, 17, NULL, 32000, 'Actif'),
(17, 'Clara', 'Dupont', 'clara.dupont@entreprise.fr', '0617181920', '2021-06-01', 8, 18, 16, 58000, 'Actif'),
(18, 'Mathis', 'Lambert', 'mathis.lambert@entreprise.fr', '0618192021', '2021-07-15', 10, 19, NULL, 62000, 'Actif'),
(19, 'Inès', 'Fontaine', 'ines.fontaine@entreprise.fr', '0619202122', '2021-08-01', 11, 20, NULL, 48000, 'Actif'),
(20, 'Paul', 'Rousseau', 'paul.rousseau@entreprise.fr', '0620212223', '2021-09-10', 12, 21, NULL, 45000, 'Actif'),
(21, 'Julie', 'Vincent', 'julie.vincent@entreprise.fr', '0621222324', '2021-10-01', 13, 22, NULL, 52000, 'Actif'),
(22, 'Raphaël', 'Muller', 'raphael.muller@entreprise.fr', '0622232425', '2021-11-05', 14, 23, NULL, 47000, 'Actif'),
(23, 'Louise', 'Lefevre', 'louise.lefevre@entreprise.fr', '0623242526', '2022-01-10', 15, 24, NULL, 29000, 'Actif'),
(24, 'Tom', 'Bertrand', 'tom.bertrand@entreprise.fr', '0624252627', '2022-02-01', 17, 25, NULL, 78000, 'Actif'),
(25, 'Alice', 'Martinez', 'alice.martinez@entreprise.fr', '0625262728', '2022-03-15', 18, 26, NULL, 54000, 'Actif'),
(26, 'Théo', 'Garnier', 'theo.garnier@entreprise.fr', '0626272829', '2022-04-01', 20, 27, NULL, 43000, 'Actif'),
(27, 'Zoé', 'Faure', 'zoe.faure@entreprise.fr', '0627282930', '2022-05-10', 4, 28, 8, 65000, 'Actif'),
(28, 'Maxime', 'Perrin', 'maxime.perrin@entreprise.fr', '0628293031', '2022-06-01', 1, 29, 1, 34000, 'Actif'),
(29, 'Charlotte', 'Morel', 'charlotte.morel@entreprise.fr', '0629303132', '2023-09-01', 2, 30, 3, 1000, 'Actif'),
(30, 'Julien', 'Andre', 'julien.andre@entreprise.fr', '0630313233', '2020-12-01', 5, 11, 10, 55000, 'Inactif');

-- =====================================================
-- INSERTION DES DONNÉES - ABSENCES
-- =====================================================

INSERT INTO ABSENCES VALUES
(1, 1, 'Congés payés', '2024-07-01', '2024-07-15', 15, 'Approuvée', '2024-05-20', 'Vacances été'),
(2, 2, 'Maladie', '2024-08-05', '2024-08-07', 3, 'Approuvée', '2024-08-05', 'Grippe'),
(3, 3, 'Congés payés', '2024-06-10', '2024-06-20', 11, 'Approuvée', '2024-04-15', 'Voyage'),
(4, 4, 'Formation', '2024-09-02', '2024-09-04', 3, 'Approuvée', '2024-07-10', 'Formation React'),
(5, 5, 'Télétravail', '2024-10-01', '2024-10-03', 3, 'Approuvée', '2024-09-25', 'Travail à distance'),
(6, 6, 'Congés payés', '2024-08-01', '2024-08-31', 31, 'Approuvée', '2024-06-01', 'Congés été'),
(7, 7, 'Maladie', '2024-09-15', '2024-09-16', 2, 'Approuvée', '2024-09-15', 'Mal de dos'),
(8, 8, 'Congé sans solde', '2024-11-01', '2024-11-05', 5, 'Approuvée', '2024-10-01', 'Raison personnelle'),
(9, 9, 'Congés payés', '2024-12-23', '2024-12-31', 9, 'Approuvée', '2024-11-01', 'Fêtes de fin d''année'),
(10, 10, 'RTT', '2024-10-18', '2024-10-18', 1, 'Approuvée', '2024-10-10', 'Journée repos'),
(11, 11, 'Maladie', '2024-07-22', '2024-07-25', 4, 'Approuvée', '2024-07-22', 'Angine'),
(12, 12, 'Congés payés', '2024-09-01', '2024-09-14', 14, 'Approuvée', '2024-07-01', 'Vacances'),
(13, 13, 'Maternité', '2024-05-01', '2024-08-15', 107, 'Approuvée', '2024-03-01', 'Congé maternité'),
(14, 14, 'Congés payés', '2024-11-15', '2024-11-22', 8, 'Approuvée', '2024-09-20', 'Voyage'),
(15, 15, 'Formation', '2024-10-14', '2024-10-16', 3, 'Approuvée', '2024-09-01', 'Séminaire IA'),
(16, 16, 'Maladie', '2024-12-02', '2024-12-04', 3, 'Approuvée', '2024-12-02', 'Gastro'),
(17, 17, 'Congés payés', '2024-08-15', '2024-08-30', 16, 'Approuvée', '2024-06-20', 'Vacances été'),
(18, 18, 'RTT', '2024-11-29', '2024-11-29', 1, 'Approuvée', '2024-11-20', 'Pont'),
(19, 19, 'Congés payés', '2024-10-21', '2024-10-25', 5, 'Approuvée', '2024-09-15', 'Court séjour'),
(20, 20, 'Maladie', '2024-06-10', '2024-06-12', 3, 'Approuvée', '2024-06-10', 'Migraine'),
(21, 21, 'Congés payés', '2024-12-20', '2025-01-03', 15, 'Approuvée', '2024-10-30', 'Fêtes'),
(22, 22, 'Formation', '2024-11-18', '2024-11-20', 3, 'Approuvée', '2024-10-15', 'Formation pédagogie'),
(23, 23, 'Congés payés', '2024-07-08', '2024-07-12', 5, 'Approuvée', '2024-06-01', 'Week-end prolongé'),
(24, 24, 'Maladie', '2024-10-07', '2024-10-09', 3, 'Approuvée', '2024-10-07', 'Rhume'),
(25, 25, 'Congés payés', '2024-09-16', '2024-09-27', 12, 'Approuvée', '2024-07-20', 'Vacances'),
(26, 26, 'RTT', '2024-12-13', '2024-12-13', 1, 'Approuvée', '2024-12-01', 'Repos'),
(27, 27, 'Congés payés', '2024-08-19', '2024-08-23', 5, 'En attente', '2024-08-10', 'Week-end prolongé'),
(28, 28, 'Maladie', '2024-11-04', '2024-11-06', 3, 'Approuvée', '2024-11-04', 'Grippe'),
(29, 5, 'Congés payés', '2024-12-27', '2025-01-06', 11, 'En attente', '2024-12-15', 'Nouvel an'),
(30, 15, 'Formation', '2024-12-09', '2024-12-11', 3, 'Approuvée', '2024-11-15', 'Conference Data');

-- =====================================================
-- VÉRIFICATION DES DONNÉES
-- =====================================================

SELECT 'DEPARTEMENTS' AS TABLE_NAME, COUNT(*) AS NB_LIGNES FROM DEPARTEMENTS
UNION ALL
SELECT 'POSTES', COUNT(*) FROM POSTES
UNION ALL
SELECT 'EMPLOYES', COUNT(*) FROM EMPLOYES
UNION ALL
SELECT 'ABSENCES', COUNT(*) FROM ABSENCES;


-- =====================================================

Script dbt utile: Dans un dossier que vous allez créer, tapez les commandes ci-dessous :

    python -m venv dbt-env
	  
	dbt-env\Scripts\activate
	  
	pip install dbt-snowflake
	  
	dbt --version
	  
	dbt init rh_project
	  
vous devrier renseigné ces informations en ligne de commande : 

      type: snowflake
      account: ......
      user: ......
      password: ........
      role: ACCOUNTADMIN
      database: RH_DATABASE
      warehouse: DBT_WH
      schema: RAW_DATA
      threads: 4

--- en suite :

	  cd rh_project
	  
	  dbt debug
	  
-- =================================================================================

Dans vscode tappez (Ctrl+Shift+F), ajoute ceci dans le même settings.json :
	  
	"search.exclude": {
    "**/dbt_internal_packages": true,
    "**/logs": true
}

*/
 --- ===============================================================
--- ============= Script de netoyage des données stg ===============

------========= stg absence ==========================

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

    FROM {{ source('raw_data', 'ABSENCES') }} 


    WHERE absence_id IS NOT NULL
      AND employe_id IS NOT NULL
      AND date_debut IS NOT NULL
      AND date_fin IS NOT NULL
)

SELECT * FROM cleaned


===================== stg_departements =================================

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

    FROM {{ source('raw_data', 'DEPARTEMENTS') }}


    WHERE departement_id IS NOT NULL
)

SELECT * FROM cleaned

===================== stg_employes ===========================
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

    FROM {{ source('raw_data', 'EMPLOYES') }}

    WHERE employe_id IS NOT NULL
)

SELECT * FROM cleaned


========= stg_poste =======================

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

    FROM {{ source('raw_data', 'POSTES') }}


    WHERE poste_id IS NOT NULL
)

SELECT * FROM cleaned

================ creer un fichier sources.yml ========================

version: 2

sources:
  - name: raw_data
    database: RH_DATABASE
    schema: RAW_DATA
    
    tables:
      - name: EMPLOYES
      - name: DEPARTEMENTS
      - name: POSTES
      - name: ABSENCES



========== snaphots =====================

============ snaphots_absences ==========
{% snapshot snapshots_absences %}

    {{
        config(
          target_database='RH_DATABASE',
          target_schema='snapshots',
          strategy='check',
          check_cols='all',
          unique_key='absence_id'
        )
    }}

    select * from {{ source('raw_data', 'ABSENCES') }}

{% endsnapshot %}



======== snaphots_departements ==============
{% snapshot snapshots_departements %}

    {{
        config(
          target_database='RH_DATABASE',
          target_schema='snapshots',
          strategy='check',
          check_cols='all',
          unique_key='departement_id'
        )
    }}

    select * from {{ source('raw_data', 'DEPARTEMENTS') }}

{% endsnapshot %}



========== snapshots_employes ===============

{% snapshot snapshots_employes %}

    {{
        config(
          target_database='RH_DATABASE',
          target_schema='snapshots',
          strategy='check',
          check_cols='all',
          unique_key='employe_id'
        )
    }}

    select * from {{ source('raw_data', 'EMPLOYES') }}

{% endsnapshot %}



================== snapshots_postes ===============

{% snapshot snapshots_postes %}

    {{
        config(
          target_database='RH_DATABASE',
          target_schema='snapshots',
          strategy='check',
          check_cols='all',
          unique_key='poste_id'
        )
    }}

    select * from {{ source('raw_data', 'POSTES') }}

{% endsnapshot %}


=========================  dtm ================================

=============== dtm_absences.sql ===========================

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

======== dtm_employes_actif_dep.sql ===============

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


====== dtm_employes_dep.sql ==================

WITH employes AS (
    SELECT
        employe_id,
        departement_id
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
    COUNT(e.employe_id) AS nombre_employes
FROM departements d
LEFT JOIN employes e
    ON d.departement_id = e.departement_id
GROUP BY
    d.departement_id,
    d.nom_departement,
    d.code_departement




=================== dtm_motif_absences.sql ===============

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




====== tests unitaires 2 exemples ===============

=== stg_absences.yml ===
version: 2

models:
  - name: stg_absences
    description: "Absences nettoyées et normalisées"

    columns:
      - name: absence_id
        description: "Identifiant unique de l'absence"
        tests:
          - not_null
          - unique

      - name: employe_id
        description: "Employé concerné par l'absence"
        tests:
          - not_null

      - name: type_absence
        description: "Type d'absence"
        tests:
          - not_null

      - name: date_debut
        description: "Date de début de l'absence"
        tests:
          - not_null

      - name: date_fin
        description: "Date de fin de l'absence"
        tests:
          - not_null

      - name: statut_demande
        description: "Statut de la demande d'absence"
        tests:
          - not_null

      - name: est_approuvee
        description: "Indique si l'absence est approuvée"
        tests:
          - not_null

      - name: commentaire
        description: "Commentaire libre de l'absence"


================  stg_employes.yml =====================

version: 2

models:
  - name: stg_employes
    description: "Table de staging des employés"
    columns:
      - name: employe_id
        description: "Identifiant unique de l'employé"
        tests:
          - not_null
          - unique

      - name: email
        description: "Email de l'employé"
        tests:
          - not_null
          - unique

      - name: nom
        description: "Nom de l'employé"
        tests:
          - not_null

      - name: prenom
        description: "Prénom de l'employé"
        tests:
          - not_null


      - name: date_embauche
        description: "Date d'embauche de l'employé"
        tests:
          - not_null

      - name: statut
        description: "Statut de l'employé"
        tests:
          - not_null


=========== Le fichier dbt_project.yml, créé automatiquement par dbt, doit contenir : =============

name: 'rh_project'
version: '1.0.0'

profile: 'rh_project' 


models:
  rh_project:
    stg:
      +materialized: table 
      +schema: stg

    dtm:
      +materialized: table
      +schema: dtm
