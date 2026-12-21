USE GoogleRemovals;
GO
-- Beat 4: Legal vs. policy-classified removals by requester group, 2019 onward

-- Query A: all countries
SELECT requester_group,
       SUM(items_removed_legal)  AS removed_legal,
       SUM(items_removed_policy) AS removed_policy,
       CAST(100.0 * SUM(items_removed_policy)
            / NULLIF(SUM(items_removed_legal) + SUM(items_removed_policy), 0)
            AS decimal(5,1)) AS policy_share_pct,
       CAST(100.0 * (SUM(items_removed_legal) + SUM(items_removed_policy))
            / NULLIF(SUM(items_requested), 0)
            AS decimal(5,1)) AS removal_rate_pct
FROM dbo.vw_removals
GROUP BY requester_group
ORDER BY policy_share_pct DESC;

-- Query B: same, excluding Russia
SELECT requester_group,
       SUM(items_removed_legal)  AS removed_legal,
       SUM(items_removed_policy) AS removed_policy,
       CAST(100.0 * SUM(items_removed_policy)
            / NULLIF(SUM(items_removed_legal) + SUM(items_removed_policy), 0)
            AS decimal(5,1)) AS policy_share_pct,
       CAST(100.0 * (SUM(items_removed_legal) + SUM(items_removed_policy))
            / NULLIF(SUM(items_requested), 0)
            AS decimal(5,1)) AS removal_rate_pct
FROM dbo.vw_removals
WHERE country_code <> 'RU'
GROUP BY requester_group
ORDER BY policy_share_pct DESC;