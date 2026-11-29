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
