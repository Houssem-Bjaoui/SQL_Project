/*
Scénario :
- Objectif :
    Identifier les 10 offres de poste "Data Analyst" en télétravail ("Anywhere") les mieux rémunérées,
    puis lister les compétences (skills) associées à chacune d'elles.
    
- Étape 1 (CTE : top_paying_jobs) :
    - Sélection des colonnes : job_id, job_title, salaire annuel moyen, nom de l’entreprise.
    - Source : table job_postings_fact (offres d’emploi) avec LEFT JOIN sur company_dim (noms des entreprises).
    - Filtres :
        - job_title_short = 'Data Analyst' → poste ciblé.
        - job_location = 'Anywhere' → télétravail.
        - salary_year_avg IS NOT NULL → salaire renseigné.
    - Tri : par salaire annuel moyen en ordre décroissant.
    - Limitation : top 10 uniquement.

- Étape 2 (requête principale) :
    - Jointure INNER JOIN avec skills_job_dim (relation entre offres et compétences) via job_id.
    - Jointure INNER JOIN avec skills_dim (liste des compétences) via skill_id.
    - Sélection : toutes les colonnes de top_paying_jobs + le nom des compétences.
    - Tri final : salaire annuel moyen en ordre décroissant.
*/

WITH top_paying_jobs AS (
    SELECT	
        job_id,
        job_title,
        salary_year_avg,
        name AS company_name
    FROM
        job_postings_fact
    LEFT JOIN company_dim 
        ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        job_title_short = 'Data Analyst' 
        AND job_location = 'Anywhere' 
        AND salary_year_avg IS NOT NULL
    ORDER BY
        salary_year_avg DESC
    LIMIT 10
)

SELECT 
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim 
    ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim 
    ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC;
