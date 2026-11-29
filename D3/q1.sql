USE helpdesk;

CREATE VIEW active_ticket AS
SELECT ticket_id, title, priority, status, created_at,
       requester_id, category_id, room_id
FROM   ticket
WHERE  status IN ('Open', 'In Progress');

SELECT   a.ticket_id, a.title, a.priority, a.status,
         r.building_code, r.room_number,
         a.created_at,
         te.name AS technician
FROM     active_ticket a
JOIN     room r          ON r.room_id = a.room_id
LEFT JOIN assignment asg ON asg.ticket_id = a.ticket_id
LEFT JOIN technician te  ON te.technician_id = asg.technician_id
ORDER BY CASE a.priority
              WHEN 'Critical' THEN 1
              WHEN 'High'     THEN 2
              WHEN 'Medium'   THEN 3
              WHEN 'Low'      THEN 4
         END,
         a.created_at;