USE GoogleRemovals;
GO
-- Beat 6: What happens to requested items, by requester group (excluding Russia), 2019 onward
SELECT COALESCE(requester_group, '** ALL (excl. Russia) **')  AS requester_group,
       SUM(items_requested)                                    AS items_requested,
       CAST(100.0 * (SUM(items_removed_legal) + SUM(items_removed_policy))
            / NULLIF(SUM(items_requested), 0) AS decimal(5,1)) AS removed_pct,
       CAST(100.0 * SUM(items_not_enough_info)
            / NULLIF(SUM(items_requested), 0) AS decimal(5,1)) AS not_enough_info_pct,
       CAST(100.0 * SUM(items_no_action_taken)
            / NULLIF(SUM(items_requested), 0) AS decimal(5,1)) AS no_action_pct,
       CAST(100.0 * SUM(items_content_not_found)
            / NULLIF(SUM(items_requested), 0) AS decimal(5,1)) AS not_found_pct,
       CAST(100.0 * SUM(items_content_already_removed)
            / NULLIF(SUM(items_requested), 0) AS decimal(5,1)) AS already_removed_pct,
       CAST(100.0 * SUM(items_no_recorded_outcome)
            / NULLIF(SUM(items_requested), 0) AS decimal(5,1)) AS no_recorded_pct
FROM dbo.vw_removals
WHERE country_code <> 'RU'
GROUP BY ROLLUP(requester_group)
ORDER BY CASE WHEN requester_group IS NULL THEN 1 ELSE 0 END,
         SUM(items_requested) DESC;