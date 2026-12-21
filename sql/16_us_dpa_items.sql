USE GoogleRemovals;
GO
-- Which U.S. requests did Google classify as coming from a data protection authority?
-- (The U.S. has no federal data protection authority.) Expect 19 items in total.
SELECT period_label,
       product,
       reason,
       number_of_requests,
       items_requested,
       items_removed_legal,
       items_removed_policy,
       items_not_enough_info,
       items_no_action_taken,
       items_content_not_found,
       items_content_already_removed
FROM dbo.vw_removals
WHERE country_code = 'US'
  AND requester_type = 'Data Protection Authority'
ORDER BY period_end_date;