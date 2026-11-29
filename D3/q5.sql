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