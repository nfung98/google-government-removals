USE GoogleRemovals;
GO
-- Which countries account for the most items since 2019?
WITH recent AS (
    SELECT country_name, items_requested
    FROM dbo.raw_removal_requests
    WHERE TRY_CAST(RIGHT(TRIM(time_period), 4) AS int) >= 2019
),
by_country AS (
    SELECT country_name, SUM(items_requested) AS items
    FROM recent
    GROUP BY country_name
)
SELECT TOP 15
       country_name,
       items,
       CAST(100.0 * items / SUM(items) OVER () AS decimal(5,1)) AS pct_of_total,
       CAST(100.0 * SUM(items) OVER (ORDER BY items DESC ROWS UNBOUNDED PRECEDING)
            / SUM(items) OVER () AS decimal(5,1)) AS cumulative_pct
FROM by_country
ORDER BY items DESC;
