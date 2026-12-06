SELECT
    e.education_name,
    COUNT(*) AS rating_count,
    COUNT(DISTINCT f.user_id) AS user_count,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM {{ ref('fact_ratings') }} f
JOIN {{ ref('dim_user') }} u ON u.user_id = f.user_id
JOIN {{ ref('sdim_education') }} e ON e.education_id = u.education_id
GROUP BY e.education_name