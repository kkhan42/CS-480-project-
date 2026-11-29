SELECT (SELECT COUNT(*) FROM assignment     WHERE ticket_id = 'TK10') AS assignments,
       (SELECT COUNT(*) FROM service_update WHERE ticket_id = 'TK10') AS updates,
       (SELECT COUNT(*) FROM ticket_device  WHERE ticket_id = 'TK10') AS devices;

DELETE FROM ticket WHERE ticket_id = 'TK10';

SELECT (SELECT COUNT(*) FROM assignment     WHERE ticket_id = 'TK10') AS assignments,
       (SELECT COUNT(*) FROM service_update WHERE ticket_id = 'TK10') AS updates,
       (SELECT COUNT(*) FROM ticket_device  WHERE ticket_id = 'TK10') AS devices;

DELETE FROM room WHERE room_id = 'RM10';
