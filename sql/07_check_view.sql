-- 07: Check the cleaned view
USE GoogleRemovals;
GO

-- Row count: expect 21,466
SELECT COUNT(*) AS row_count FROM dbo.vw_removals;

-- Requester groups: every type should land in a group, and none should be missing
SELECT requester_group, requester_type, COUNT(*) AS row_count
FROM dbo.vw_removals
GROUP BY requester_group, requester_type
ORDER BY requester_group, requester_type;

-- Missing outcomes: expect 80,932
SELECT SUM(items_no_recorded_outcome) AS no_outcome_total FROM dbo.vw_removals;
