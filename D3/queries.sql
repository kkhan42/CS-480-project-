USE helpdesk;

-- Q1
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

-- Q2
SELECT   te.technician_id, te.name,
         COUNT(a.ticket_id)   AS active_tickets,
         SUM(asg.hours_spent) AS total_hours
FROM     technician te
LEFT JOIN assignment asg  ON asg.technician_id = te.technician_id
LEFT JOIN active_ticket a ON a.ticket_id = asg.ticket_id
GROUP BY te.technician_id, te.name
ORDER BY active_tickets DESC, total_hours DESC, te.technician_id;

-- Q3
SELECT   d.asset_tag, d.type, d.model,
         COUNT(*) AS ticket_count
FROM     device d
JOIN     ticket_device td ON td.asset_tag = d.asset_tag
JOIN     ticket t         ON t.ticket_id  = td.ticket_id
WHERE    t.created_at >= '2026-10-01'
  AND    t.created_at <  '2026-12-01'
GROUP BY d.asset_tag, d.type, d.model
HAVING   COUNT(*) >= 2
ORDER BY ticket_count DESC, d.asset_tag;

-- Q4
SELECT   r.building_code, r.room_number,
         COUNT(*) AS ticket_count
FROM     room r
JOIN     ticket t ON t.room_id = r.room_id
WHERE    t.created_at >= '2026-10-01'
  AND    t.created_at <  '2026-12-01'
GROUP BY r.room_id, r.building_code, r.room_number
HAVING   COUNT(*) >= 2
ORDER BY ticket_count DESC, r.building_code, r.room_number;

-- Q5
SELECT   t.ticket_id, t.title, t.created_at, t.status,
         te.name AS technician_assigned, asg.date_assigned
FROM     ticket t
LEFT JOIN assignment asg ON asg.ticket_id = t.ticket_id
LEFT JOIN technician te  ON te.technician_id = asg.technician_id
WHERE    t.ticket_id = 'TK12'
ORDER BY asg.date_assigned;

SELECT   su.updated_at, te.name AS technician, su.details
FROM     service_update su
JOIN     technician te ON te.technician_id = su.technician_id
WHERE    su.ticket_id = 'TK12'
ORDER BY su.updated_at;

-- Q6
WITH ranked AS (
  SELECT su.ticket_id, su.updated_at, su.details, su.technician_id,
         ROW_NUMBER() OVER (PARTITION BY su.ticket_id
                            ORDER BY su.updated_at DESC) AS rn
  FROM service_update su)
SELECT   r.ticket_id, t.title, t.status, r.updated_at,
         te.name AS technician, r.details
FROM     ranked r
JOIN     ticket t      ON t.ticket_id = r.ticket_id
JOIN     technician te ON te.technician_id = r.technician_id
WHERE    r.rn = 1
ORDER BY r.ticket_id;

-- Q7
SELECT   asg.technician_id, te.name, asg.ticket_id,
         asg.date_assigned, asg.hours_spent,
         SUM(asg.hours_spent) OVER (PARTITION BY asg.technician_id
                                    ORDER BY asg.date_assigned) AS running_total
FROM     assignment asg
JOIN     technician te ON te.technician_id = asg.technician_id
ORDER BY asg.technician_id, asg.date_assigned;

-- Q8
SELECT   te.technician_id, te.name, asg.ticket_id, asg.hours_spent
FROM     assignment asg
JOIN     technician te ON te.technician_id = asg.technician_id
WHERE    asg.hours_spent > (SELECT AVG(hours_spent) FROM assignment)
ORDER BY asg.hours_spent DESC, te.technician_id;

-- Q9
-- Q9 (R2): List requesters who have no phone number.
SELECT r.requester_id, r.name, r.campus_email
FROM requester AS r
WHERE NOT EXISTS (
    SELECT 1
    FROM requester_phone AS rp
    WHERE rp.requester_id = r.requester_id
)
ORDER BY r.requester_id;

-- Q10
-- Q10 (R13, R14, R17): Delete ticket TK02 and demonstrate ON DELETE CASCADE.
START TRANSACTION;
SELECT 'ticket' AS table_name, COUNT(*) AS row_count
FROM ticket WHERE ticket_id = 'TK02'
UNION ALL
SELECT 'ticket_device', COUNT(*)
FROM ticket_device WHERE ticket_id = 'TK02'
UNION ALL
SELECT 'assignment', COUNT(*)
FROM assignment WHERE ticket_id = 'TK02'
UNION ALL
SELECT 'service_update', COUNT(*)
FROM service_update WHERE ticket_id = 'TK02';
DELETE FROM ticket
WHERE ticket_id = 'TK02';
SELECT 'ticket' AS table_name, COUNT(*) AS row_count
FROM ticket WHERE ticket_id = 'TK02'
UNION ALL
SELECT 'ticket_device', COUNT(*)
FROM ticket_device WHERE ticket_id = 'TK02'
UNION ALL
SELECT 'assignment', COUNT(*)
FROM assignment WHERE ticket_id = 'TK02'
UNION ALL
SELECT 'service_update', COUNT(*)
FROM service_update WHERE ticket_id = 'TK02';
ROLLBACK;

-- Q11
-- Before: TK21 is In Progress with 0.0 hours
SELECT   t.ticket_id, t.status, te.name AS technician, asg.hours_spent
FROM     ticket t
JOIN     assignment asg ON asg.ticket_id = t.ticket_id
JOIN     technician te  ON te.technician_id = asg.technician_id
WHERE    t.ticket_id = 'TK21';

-- Q11: Resolve TK21 in one transaction (R16, R18, R19).
START TRANSACTION;

UPDATE assignment
SET    hours_spent = 1.5
WHERE  ticket_id = 'TK21' AND technician_id = 'TE15';

INSERT INTO service_update (update_id, updated_at, details, ticket_id, technician_id)
VALUES ('UP26', NOW(), 'Fixed projector flickering and verified display output', 'TK21', 'TE15');

UPDATE ticket
SET    status = 'Resolved'
WHERE  ticket_id = 'TK21';

COMMIT;

SELECT   t.ticket_id, t.status, te.name AS technician,
         asg.hours_spent, su.updated_at, su.details
FROM     ticket t
JOIN     assignment asg ON asg.ticket_id = t.ticket_id
JOIN     technician te  ON te.technician_id = asg.technician_id
JOIN     service_update su ON su.ticket_id = t.ticket_id
                          AND su.technician_id = asg.technician_id
WHERE    t.ticket_id = 'TK21' AND su.update_id = 'UP26';

-- Q12
-- Q12: Requesters with two or more tickets (R9).
SELECT   r.requester_id, r.name, r.campus_email,
         COUNT(t.ticket_id) AS ticket_count
FROM     requester r
JOIN     ticket t ON t.requester_id = r.requester_id
GROUP BY r.requester_id, r.name, r.campus_email
HAVING   COUNT(t.ticket_id) >= 2
ORDER BY ticket_count DESC, r.requester_id;
