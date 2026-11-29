USE helpdesk;

-- Q9 (R2): List requesters who have no phone number.
SELECT r.requester_id, r.name, r.campus_email
FROM requester AS r
WHERE NOT EXISTS (
    SELECT 1
    FROM requester_phone AS rp
    WHERE rp.requester_id = r.requester_id
)
ORDER BY r.requester_id;