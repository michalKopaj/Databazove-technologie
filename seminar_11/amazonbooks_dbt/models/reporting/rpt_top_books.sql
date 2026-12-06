SELECT
    b.isbn,
    b.title,
    a.author_name,
    COUNT(*) AS rating_count,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM {{ ref('fact_ratings') }} f
JOIN {{ ref('dim_book') }} b ON b.isbn = f.isbn
JOIN {{ ref('sdim_author') }} a ON a.author_id = b.author_id
WHERE b.isbn <> 'UNKNOWN'
GROUP BY b.isbn, b.title, a.author_name