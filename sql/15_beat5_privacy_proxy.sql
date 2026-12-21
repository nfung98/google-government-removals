USE GoogleRemovals;
GO
-- Beat 5: Privacy proxy. Share of each country's requested items that cite privacy
-- or come from a data protection authority, U.S. and peers, 2019 onward
SELECT r.country_name,
       r.is_peer,
       SUM(v.items_requested) AS items_requested,

       -- Items citing privacy and security
       CAST(100.0 * SUM(CASE WHEN v.reason = 'Privacy and security'
                             THEN v.items_requested ELSE 0 END)
            / NULLIF(SUM(v.items_requested), 0) AS decimal(5,1)) AS privacy_reason_pct,

       -- Items from data protection authorities (count and share)
       SUM(CASE WHEN v.requester_type = 'Data Protection Authority'
                THEN v.items_requested ELSE 0 END)              AS dpa_items,
       CAST(100.0 * SUM(CASE WHEN v.requester_type = 'Data Protection Authority'
                             THEN v.items_requested ELSE 0 END)
            / NULLIF(SUM(v.items_requested), 0) AS decimal(5,1)) AS dpa_pct,

       -- Either one (counted once, even if both apply)
       CAST(100.0 * SUM(CASE WHEN v.reason = 'Privacy and security'
                               OR v.requester_type = 'Data Protection Authority'
                             THEN v.items_requested ELSE 0 END)
            / NULLIF(SUM(v.items_requested), 0) AS decimal(5,1)) AS privacy_or_dpa_pct
FROM dbo.vw_removals AS v
JOIN dbo.country_reference AS r
  ON r.country_code = v.country_code
GROUP BY r.country_name, r.is_peer
ORDER BY privacy_reason_pct DESC;