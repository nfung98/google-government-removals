-- 04: Investigate rows where outcomes do not add up to items requested
USE GoogleRemovals;
GO

-- CHECK 5A: Summary of rows where outcomes don't add up
WITH checked AS (
    SELECT *,
           TRY_CAST(RIGHT(TRIM(time_period), 4) AS int) AS yr,
           items_requested
         - (items_removed_legal + items_removed_policy + items_content_not_found
          + items_not_enough_info + items_no_action_taken + items_content_already_removed)
             AS difference
    FROM dbo.raw_removal_requests
)
SELECT CASE WHEN yr < 2019 THEN 'Before 2019' ELSE '2019 onward' END AS era,
       CASE WHEN difference > 0 THEN 'Items with no outcome'
            ELSE 'More outcomes than items' END AS gap_type,
       COUNT(*)        AS row_count,
       SUM(difference) AS total_difference,
       MIN(difference) AS smallest_gap,
       MAX(difference) AS largest_gap
FROM checked
WHERE difference <> 0
GROUP BY CASE WHEN yr < 2019 THEN 'Before 2019' ELSE '2019 onward' END,
         CASE WHEN difference > 0 THEN 'Items with no outcome'
              ELSE 'More outcomes than items' END
ORDER BY era, gap_type;

-- CHECK 5B: Top 10 rows with the biggest gaps
WITH checked AS (
    SELECT *,
           items_requested
         - (items_removed_legal + items_removed_policy + items_content_not_found
          + items_not_enough_info + items_no_action_taken + items_content_already_removed)
             AS difference
    FROM dbo.raw_removal_requests
)
SELECT TOP 10
       time_period, country_name, requestor, product, reason,
       items_requested, difference
FROM checked
WHERE difference <> 0
ORDER BY ABS(difference) DESC;
