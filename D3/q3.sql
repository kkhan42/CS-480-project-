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