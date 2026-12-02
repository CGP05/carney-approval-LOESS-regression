-- Used this SQL query to select the 3 poll entries with an invalid/blank polling method by their known approval values. The query retrieves all columns from the 'carney_polls' table where the 'Approve' column matches any of the specified values ('45', '42', '41').
SELECT *
FROM carney_polls
WHERE Approve IN ('45', '42', '41')
ORDER BY 
    CASE Approve
        WHEN Approve = '45' THEN 1
        WHEN Approve = '42' THEN 2
        WHEN Approve = '41' THEN 3
    END;