SELECT
    MAKE_DATE(d.year, d.month, 1) AS rating_month,
    COUNT(*) AS rating_count,
    ROUND(AVG(f.rating), 2) AS avg_rating,
    COUNT(DISTINCT f.user_id) AS active_users
FROM {{ ref('fact_ratings') }} f
JOIN {{ ref('dim_date') }} d ON d.date_id = f.date_id
GROUP BY d.year, d.month