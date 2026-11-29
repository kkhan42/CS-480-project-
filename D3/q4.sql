SELECT   r.building_code, r.room_number,
         COUNT(*) AS ticket_count
FROM     room r
JOIN     ticket t ON t.room_id = r.room_id
WHERE    t.created_at >= '2026-10-01'
  AND    t.created_at <  '2026-12-01'
GROUP BY r.room_id, r.building_code, r.room_number
HAVING   COUNT(*) >= 2
ORDER BY ticket_count DESC, r.building_code, r.room_number;