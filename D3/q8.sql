SELECT   te.technician_id, te.name, asg.ticket_id, asg.hours_spent
FROM     assignment asg
JOIN     technician te ON te.technician_id = asg.technician_id
WHERE    asg.hours_spent > (SELECT AVG(hours_spent) FROM assignment)
ORDER BY asg.hours_spent DESC, te.technician_id;