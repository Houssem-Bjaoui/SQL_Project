/*
Scénario :
- Objectif :
    Identifier les 5 compétences (skills) les plus demandées pour les postes de "Data Analyst"
    en télétravail.

- Tables utilisées :
    - job_postings_fact : informations sur les offres d’emploi.
    - skills_job_dim : relation entre offres d’emploi et compétences.
    - skills_dim : liste des compétences.

- Filtres appliqués :
    - job_title_short = 'Data Analyst' → poste ciblé.
    - job_work_from_home = True → uniquement les offres en télétravail.

- Calcul :
    - COUNT(skills_job_dim.job_id) → nombre d’offres demandant chaque compétence.

- Groupement :
    - GROUP BY skills → regroupement par compétence.

- Tri :
    - Par demande (demand_count) en ordre décroissant.

- Limitation :
    - LIMIT 5 → afficher les 5 compétences les plus demandées.
*/

SELECT 
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim 
    ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' 
    AND job_work_from_home = True 
GROUP BY
    skills
ORDER BY
    demand_count DESC
LIMIT 5;
