USE GoogleRemovals;
GO
-- What lies behind South Korea's and Australia's high policy-classified shares? 2019 onward

-- Query A: by requester type
SELECT country_name, requester_type,
       SUM(items_requested)      AS items_requested,
       SUM(items_removed_legal)  AS removed_legal,
       SUM(items_removed_policy) AS removed_policy
FROM dbo.vw_removals
WHERE country_code IN ('KR', 'AU')
GROUP BY country_name, requester_type
ORDER BY country_name, removed_policy DESC;

-- Query B: by reason
SELECT country_name, reason,
       SUM(items_requested)      AS items_requested,
       SUM(items_removed_legal)  AS removed_legal,
       SUM(items_removed_policy) AS removed_policy
FROM dbo.vw_removals
WHERE country_code IN ('KR', 'AU')
GROUP BY country_name, reason
ORDER BY country_name, removed_policy DESC;