/*
Scénario :
- Objectif :
    Identifier les 25 compétences (skills) les mieux rémunérées pour les postes de "Data Analyst"
    en télétravail, en se basant sur le salaire annuel moyen.

- Tables utilisées :
    - job_postings_fact : informations principales sur les offres d’emploi.
    - skills_job_dim : table de liaison entre les offres d’emploi et les compétences.
    - skills_dim : liste et détails des compétences.

- Filtres appliqués :
    - job_title_short = 'Data Analyst' → ciblage du poste.
    - salary_year_avg IS NOT NULL → uniquement les offres avec salaire renseigné.
    - job_work_from_home = True → uniquement les offres en télétravail.

- Calcul :
    - AVG(salary_year_avg) → calcul de la moyenne des salaires par compétence.
    - ROUND(..., 0) → arrondi à l’unité.

- Groupement :
    - GROUP BY skills → regroupement par compétence.

- Tri :
    - Par avg_salary en ordre décroissant.

- Limitation :
    - LIMIT 25 → affichage des 25 compétences les mieux rémunérées.
*/

SELECT 
    skills,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim 
    ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim 
    ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = True 
GROUP BY
    skills
ORDER BY
    avg_salary DESC
LIMIT 25;
