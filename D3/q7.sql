WITH tech_hours AS (
  SELECT   c.name AS category, te.technician_id, te.name,
           SUM(asg.hours_spent) AS hours
  FROM     assignment asg
  JOIN     ticket t         ON t.ticket_id = asg.ticket_id
  JOIN     issue_category c ON c.category_id = t.category_id
  JOIN     technician te    ON te.technician_id = asg.technician_id
  GROUP BY c.category_id, c.name, te.technician_id, te.name)
SELECT   category, technician_id, name, hours,
         RANK() OVER (PARTITION BY category ORDER BY hours DESC) AS rnk
FROM     tech_hours
ORDER BY category, rnk;
