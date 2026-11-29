USE helpdesk;

-- Q12: Requesters with two or more tickets (R9).
SELECT   r.requester_id, r.name, r.campus_email,
         COUNT(t.ticket_id) AS ticket_count
FROM     requester r
JOIN     ticket t ON t.requester_id = r.requester_id
GROUP BY r.requester_id, r.name, r.campus_email
HAVING   COUNT(t.ticket_id) >= 2
ORDER BY ticket_count DESC, r.requester_id;
