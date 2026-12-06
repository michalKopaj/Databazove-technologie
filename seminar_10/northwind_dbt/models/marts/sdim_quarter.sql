SELECT
    q AS idsdim_quarter,
    q AS quarter,
    'Q' || q AS quarter_name
FROM GENERATE_SERIES(1, 4) AS gs(q)

UNION ALL

SELECT -1, 0, 'Unknown'