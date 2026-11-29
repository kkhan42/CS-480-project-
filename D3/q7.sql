SELECT   asg.technician_id, te.name, asg.ticket_id,
         asg.date_assigned, asg.hours_spent,
         SUM(asg.hours_spent) OVER (PARTITION BY asg.technician_id
                                    ORDER BY asg.date_assigned) AS running_total
FROM     assignment asg
JOIN     technician te ON te.technician_id = asg.technician_id
ORDER BY asg.technician_id, asg.date_assigned;