-- This SQL query calculates the average approval percentage and the count of polls for each polling method in the 'carney_polls' table.
SELECT 
    Polling_method,
    AVG(CAST(Replace(Approve, '%', '') AS REAL)) as avg_approval,
    COUNT(*) as poll_count
FROM carney_polls
GROUP BY Polling_method
ORDER BY poll_count DESC;