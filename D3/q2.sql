SELECT   te.technician_id, te.name,
         COUNT(a.ticket_id)   AS active_tickets,
         SUM(asg.hours_spent) AS total_hours
FROM     technician te
LEFT JOIN assignment asg  ON asg.technician_id = te.technician_id
LEFT JOIN active_ticket a ON a.ticket_id = asg.ticket_id
GROUP BY te.technician_id, te.name
ORDER BY active_tickets DESC, total_hours DESC, te.technician_id;