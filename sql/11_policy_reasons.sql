USE GoogleRemovals;
GO
-- Which reasons drive policy-classified removals? 2019 onward

-- Query A: all countries except Russia
WITH by_reason AS (
    SELECT reason, SUM(items_removed_policy) AS removed_policy
    FROM dbo.vw_removals
    WHERE country_code <> 'RU'
    GROUP BY reason
)
SELECT TOP 10
       reason,
       removed_policy,
       CAST(100.0 * removed_policy / SUM(removed_policy) OVER () AS decimal(5,1)) AS pct_of_policy_removals,
       SUM(removed_policy) OVER () AS total_policy_removals
FROM by_reason
ORDER BY removed_policy DESC;

-- Query B: all countries except Russia and South Korea
WITH by_reason AS (
    SELECT reason, SUM(items_removed_policy) AS removed_policy
    FROM dbo.vw_removals
    WHERE country_code NOT IN ('RU', 'KR')
    GROUP BY reason
)
SELECT TOP 10
       reason,
       removed_policy,
       CAST(100.0 * removed_policy / SUM(removed_policy) OVER () AS decimal(5,1)) AS pct_of_policy_removals,
       SUM(removed_policy) OVER () AS total_policy_removals
FROM by_reason
ORDER BY removed_policy DESC;