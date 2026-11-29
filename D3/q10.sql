USE helpdesk;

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