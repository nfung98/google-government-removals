USE GoogleRemovals;
GO
-- Beat 5: U.S. and peers (G20 members rated Free, Freedom House 2026), 2019 onward
SELECT country_name,
       country_code,
       SUM(items_requested)      AS items_requested,
       SUM(items_removed_legal)  AS removed_legal,
       SUM(items_removed_policy) AS removed_policy,
       CAST(100.0 * SUM(items_removed_policy)
            / NULLIF(SUM(items_removed_legal) + SUM(items_removed_policy), 0)
            AS decimal(5,1)) AS policy_share_pct,
       CAST(100.0 * (SUM(items_removed_legal) + SUM(items_removed_policy))
            / NULLIF(SUM(items_requested), 0)
            AS decimal(5,1)) AS removal_rate_pct
FROM dbo.vw_removals
WHERE country_code IN ('US','GB','DE','FR','IT','CA','JP','KR','AU','BR','AR','ZA')
GROUP BY country_name, country_code
ORDER BY items_requested DESC;