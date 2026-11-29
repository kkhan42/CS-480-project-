USE helpdesk;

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
