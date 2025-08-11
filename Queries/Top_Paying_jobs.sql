/*
Scénario :
- Objectif : Identifier les 10 offres de poste "Data Analyst" en télétravail ("Anywhere") avec un salaire annuel moyen renseigné, 
  classées par rémunération décroissante.
- Tables utilisées :
    - job_postings_fact : contient les informations principales sur les offres d’emploi.
    - company_dim : contient les détails des entreprises (nom, etc.).
- Filtres appliqués :
    - job_title_short = 'Data Analyst' → poste ciblé.
    - job_location = 'Anywhere' → offres 100 % télétravail.
    - salary_year_avg IS NOT NULL → salaire renseigné uniquement.
- Jointure :
    - LEFT JOIN avec company_dim pour obtenir le nom de l’entreprise.
- Tri :
    - Par salary_year_avg en ordre décroissant.
- Limitation :
    - Affichage des 10 offres les mieux rémunérées.
*/

SELECT	
	job_id,
	job_title,
	job_location,
	job_schedule_type,
	salary_year_avg,
	job_posted_date,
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
LIMIT 10;
