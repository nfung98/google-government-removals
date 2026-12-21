-- 03: Data quality checks on the raw table
USE GoogleRemovals;
GO

-- CHECK 1: Do the six outcome columns add up to items_requested on every row?
-- Result: 117 rows do not (investigated in script 04)
SELECT COUNT(*) AS rows_that_dont_add_up
FROM dbo.raw_removal_requests
WHERE items_requested <>
      items_removed_legal + items_removed_policy + items_content_not_found
    + items_not_enough_info + items_no_action_taken + items_content_already_removed;

-- CHECK 1b: Are any number cells blank (NULL)?
-- Blank rows are skipped by Check 1, so I count them separately.
-- Expected result: 0
SELECT COUNT(*) AS rows_with_blank_numbers
FROM dbo.raw_removal_requests
WHERE items_requested IS NULL
   OR items_removed_legal IS NULL OR items_removed_policy IS NULL
   OR items_content_not_found IS NULL OR items_not_enough_info IS NULL
   OR items_no_action_taken IS NULL OR items_content_already_removed IS NULL;

-- CHECK 2: Which reporting periods exist, in the right order?
SELECT time_period, COUNT(*) AS row_count
FROM dbo.raw_removal_requests
GROUP BY time_period
ORDER BY TRY_CAST(RIGHT(TRIM(time_period), 4) AS int), time_period;

-- CHECK 3: Which requester types exist, and in which years?
SELECT requestor,
       MIN(TRY_CAST(RIGHT(TRIM(time_period), 4) AS int)) AS first_year,
       MAX(TRY_CAST(RIGHT(TRIM(time_period), 4) AS int)) AS last_year,
       COUNT(*) AS row_count
FROM dbo.raw_removal_requests
GROUP BY requestor
ORDER BY first_year, requestor;

-- CHECK 4: Is the legal-vs-policy split reported before 2019?
SELECT CASE WHEN TRY_CAST(RIGHT(TRIM(time_period), 4) AS int) < 2019
            THEN 'Before 2019' ELSE '2019 onward' END AS era,
       SUM(items_removed_legal)  AS removed_legal,
       SUM(items_removed_policy) AS removed_policy
FROM dbo.raw_removal_requests
GROUP BY CASE WHEN TRY_CAST(RIGHT(TRIM(time_period), 4) AS int) < 2019
              THEN 'Before 2019' ELSE '2019 onward' END;
