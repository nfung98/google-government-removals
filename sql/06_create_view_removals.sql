USE GoogleRemovals;
GO
-- Clean view of removal requests, 2019 onward (detailed reporting format)
GO
CREATE VIEW dbo.vw_removals AS
WITH base AS (
    SELECT
        TRIM(time_period)                                   AS period_label,
        TRY_CAST(RIGHT(TRIM(time_period), 4) AS int)        AS period_year,
        CASE WHEN TRIM(time_period) LIKE 'January%' THEN 1 ELSE 2 END AS period_half,
        CAST(TRIM(country_name)   AS nvarchar(100))         AS country_name,
        CAST(TRIM(cldr_territory) AS nvarchar(10))          AS country_code,
        CAST(TRIM(requestor)      AS nvarchar(100))         AS requester_raw,
        CAST(TRIM(product)        AS nvarchar(100))         AS product,
        CAST(TRIM(reason)         AS nvarchar(100))         AS reason,
        number_of_requests,
        items_requested,
        items_removed_legal,
        items_removed_policy,
        items_content_not_found,
        items_not_enough_info,
        items_no_action_taken,
        items_content_already_removed,
        items_requested
          - (items_removed_legal + items_removed_policy + items_content_not_found
           + items_not_enough_info + items_no_action_taken + items_content_already_removed)
                                                            AS outcome_gap
    FROM dbo.raw_removal_requests
)
SELECT
    period_label,
    period_year,
    period_half,
    DATEFROMPARTS(period_year,
                  CASE WHEN period_half = 1 THEN 6  ELSE 12 END,
                  CASE WHEN period_half = 1 THEN 30 ELSE 31 END) AS period_end_date,
    country_name,
    country_code,

    -- Fix Google's typo
    CASE WHEN requester_raw = 'Supression Orders' THEN 'Suppression Orders'
         ELSE requester_raw END                             AS requester_type,

    -- Requester grouping
    CASE
        WHEN requester_raw IN ('Court Order directed at Google',
                               'Court Order directed at 3rd party',
                               'Supression Orders')         THEN 'Courts'
        WHEN requester_raw IN ('Data Protection Authority',
                               'Consumer Protection Authority',
                               'Information and Communications Authority')
                                                            THEN 'Regulators'
        WHEN requester_raw IN ('Police', 'Military')        THEN 'Police and military'
        WHEN requester_raw = 'Government Officials'         THEN 'Government officials'
        ELSE 'Other'
    END                                                     AS requester_group,

    product,
    reason,
    number_of_requests,
    items_requested,
    items_removed_legal,
    items_removed_policy,
    items_content_not_found,
    items_not_enough_info,
    items_no_action_taken,
    items_content_already_removed,
    CASE WHEN outcome_gap > 0 THEN outcome_gap ELSE 0 END   AS items_no_recorded_outcome
FROM base
WHERE period_year >= 2019;
