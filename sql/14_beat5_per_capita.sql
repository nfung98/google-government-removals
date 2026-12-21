USE GoogleRemovals;
GO
-- Beat 5: Items requested per million internet users per year, U.S. and peers, 2019 onward
WITH span AS (
    SELECT COUNT(DISTINCT period_label) / 2.0 AS years       -- 15 half-years = 7.5 years
    FROM dbo.vw_removals
),
by_country AS (
    SELECT country_code, SUM(items_requested) AS items_requested
    FROM dbo.vw_removals
    GROUP BY country_code
)
SELECT r.country_name,
       r.is_peer,
       b.items_requested,
       CAST(r.population * r.internet_users_pct / 100 AS bigint) AS internet_users,
       CAST(b.items_requested / s.years
            / (r.population * r.internet_users_pct / 100.0 / 1000000)
            AS decimal(10,1)) AS items_per_million_users_per_year
FROM by_country AS b
JOIN dbo.country_reference AS r
  ON r.country_code = b.country_code
CROSS JOIN span AS s
ORDER BY items_per_million_users_per_year DESC;