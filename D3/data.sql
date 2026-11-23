USE helpdesk;

-- requester = 25 rows
INSERT INTO
    requester (
        requester_id,
        name,
        campus_email
    )
VALUES (
        'RQ01',
        'Maya Patel',
        'maya@campus.edu'
    ),
    (
        'RQ02',
        'Omar Shah',
        'omar@campus.edu'
    ),
    (
        'RQ03',
        'Lina Chen',
        'lina@campus.edu'
    ),
    (
        'RQ04',
        'Daniel Ortiz',
        'daniel.ortiz@campus.edu'
    ),
    (
        'RQ05',
        'Priya Nair',
        'priya.nair@campus.edu'
    ),
    (
        'RQ06',
        'Ethan Brooks',
        'ethan.brooks@campus.edu'
    ),
    (
        'RQ07',
        'Sofia Rossi',
        'sofia.rossi@campus.edu'
    ),
    (
        'RQ08',
        'Marcus Johnson',
        'marcus.johnson@campus.edu'
    ),
    (
        'RQ09',
        'Aisha Khan',
        'aisha.khan@campus.edu'
    ),
    (
        'RQ10',
        'Lucas Meyer',
        'lucas.meyer@campus.edu'
    ),
    (
        'RQ11',
        'Hannah Kim',
        'hannah.kim@campus.edu'
    ),
    (
        'RQ12',
        'Diego Ramirez',
        'diego.ramirez@campus.edu'
    ),
    (
        'RQ13',
        'Grace Okafor',
        'grace.okafor@campus.edu'
    ),
    (
        'RQ14',
        'Noah Williams',
        'noah.williams@campus.edu'
    ),
    (
        'RQ15',
        'Fatima Ali',
        'fatima.ali@campus.edu'
    ),
    (
        'RQ16',
        'Ryan O''Connor',
        'ryan.oconnor@campus.edu'
    ),
    (
        'RQ17',
        'Mei Tanaka',
        'mei.tanaka@campus.edu'
    ),
    (
        'RQ18',
        'Jacob Fischer',
        'jacob.fischer@campus.edu'
    ),
    (
        'RQ19',
        'Isabella Cruz',
        'isabella.cruz@campus.edu'
    ),
    (
        'RQ20',
        'Arjun Mehta',
        'arjun.mehta@campus.edu'
    ),
    (
        'RQ21',
        'Chloe Dubois',
        'chloe.dubois@campus.edu'
    ),
    (
        'RQ22',
        'Samuel Green',
        'samuel.green@campus.edu'
    ),
    (
        'RQ23',
        'Nadia Petrova',
        'nadia.petrova@campus.edu'
    ),
    (
        'RQ24',
        'Tyler Brown',
        'tyler.brown@campus.edu'
    ),
    (
        'RQ25',
        'Zara Hussain',
        'zara.hussain@campus.edu'
    );

-- requester_phone = 23 rows
INSERT INTO
    requester_phone (requester_id, phone_number)
VALUES ('RQ01', '312-555-0101'),
    ('RQ01', '312-555-0102'),
    ('RQ03', '312-555-0103'),
    ('RQ04', '773-555-0104'),
    ('RQ05', '872-555-0111'),
    ('RQ05', '872-555-0118'),
    ('RQ07', '773-555-0125'),
    ('RQ08', '872-555-0132'),
    ('RQ09', '872-555-0139'),
    ('RQ09', '872-555-0146'),
    ('RQ11', '773-555-0153'),
    ('RQ12', '312-555-0160'),
    ('RQ13', '872-555-0167'),
    ('RQ15', '872-555-0174'),
    ('RQ16', '773-555-0181'),
    ('RQ17', '312-555-0188'),
    ('RQ17', '312-555-0195'),
    ('RQ18', '312-555-0202'),
    ('RQ20', '312-555-0209'),
    ('RQ21', '312-555-0216'),
    ('RQ22', '773-555-0223'),
    ('RQ23', '872-555-0230'),
    ('RQ25', '312-555-0237');

-- technician = 20 rows
INSERT INTO
    technician (
        technician_id,
        name,
        work_email
    )
VALUES (
        'TE01',
        'Alex Rao',
        'alex@campus.edu'
    ),
    (
        'TE02',
        'Sara Kim',
        'sara@campus.edu'
    ),
    (
        'TE03',
        'Jordan Lee',
        'jordan@campus.edu'
    ),
    (
        'TE04',
        'Kevin Walsh',
        'kevin.walsh@it.campus.edu'
    ),
    (
        'TE05',
        'Elena Petrovic',
        'elena.petrovic@it.campus.edu'
    ),
    (
        'TE06',
        'Raj Malhotra',
        'raj.malhotra@it.campus.edu'
    ),
    (
        'TE07',
        'Tasha Moore',
        'tasha.moore@it.campus.edu'
    ),
    (
        'TE08',
        'Brian Cho',
        'brian.cho@it.campus.edu'
    ),
    (
        'TE09',
        'Laura Jensen',
        'laura.jensen@it.campus.edu'
    ),
    (
        'TE10',
        'Victor Alvarez',
        'victor.alvarez@it.campus.edu'
    ),
    (
        'TE11',
        'Monica Reyes',
        'monica.reyes@it.campus.edu'
    ),
    (
        'TE12',
        'Hassan Qureshi',
        'hassan.qureshi@it.campus.edu'
    ),
    (
        'TE13',
        'Emily Carter',
        'emily.carter@it.campus.edu'
    ),
    (
        'TE14',
        'Tom Nguyen',
        'tom.nguyen@it.campus.edu'
    ),
    (
        'TE15',
        'Olga Ivanova',
        'olga.ivanova@it.campus.edu'
    ),
    (
        'TE16',
        'Chris Bennett',
        'chris.bennett@it.campus.edu'
    ),
    (
        'TE17',
        'Nina Shah',
        'nina.shah@it.campus.edu'
    ),
    (
        'TE18',
        'Paul Adeyemi',
        'paul.adeyemi@it.campus.edu'
    ),
    (
        'TE19',
        'Rachel Stone',
        'rachel.stone@it.campus.edu'
    ),
    (
        'TE20',
        'Ivan Kowalski',
        'ivan.kowalski@it.campus.edu'
    );

-- room: 20 rows
INSERT INTO
    room (
        room_id,
        building_code,
        room_number
    )
VALUES ('RM01', 'SCE', '101'),
    ('RM02', 'SES', '102'),
    ('RM03', 'LIB', '201'),
    ('RM04', 'SES', '210'),
    ('RM05', 'SES', 'B05'),
    ('RM06', 'LIB', '105'),
    ('RM07', 'LIB', '310'),
    ('RM08', 'SCE', '120'),
    ('RM09', 'SCE', '121'),
    ('RM10', 'SCE', '240'),
    ('RM11', 'BSB', '100'),
    ('RM12', 'BSB', '215'),
    ('RM13', 'BSB', '330'),
    ('RM14', 'HUM', '110'),
    ('RM15', 'HUM', '205'),
    ('RM16', 'ART', '101'),
    ('RM17', 'ART', '150'),
    ('RM18', 'ADM', '010'),
    ('RM19', 'STU', '200'),
    ('RM20', 'STU', '210');

-- issue_category: 6 rows
INSERT INTO
    issue_category (
        category_id,
        name,
        description
    )
VALUES (
        'CAT01',
        'Hardware',
        'Issues related to physical equipment'
    ),
    (
        'CAT02',
        'Network',
        'Issues related to internet and network connections'
    ),
    (
        'CAT03',
        'Software',
        'Issues related to applications and logins'
    ),
    (
        'CAT04',
        'Audiovisual',
        'Projectors, displays, speakers, microphones and lecture capture'
    ),
    (
        'CAT05',
        'Printing',
        'Printers, scanners and print queues'
    ),
    (
        'CAT06',
        'Accounts & Access',
        'Campus accounts, passwords and card access'
    );

-- device: 22 rows
INSERT INTO
    device (
        asset_tag,
        type,
        model,
        current_status,
        serial_number,
        room_id
    )
VALUES (
        'DEV01',
        'Projector',
        'Epson X1',
        'Working',
        'S001',
        'RM01'
    ),
    (
        'DEV02',
        'Computer',
        'Dell 3050',
        'Faulty',
        NULL,
        'RM01'
    ),
    (
        'DEV03',
        'Router',
        'Cisco R1',
        'Working',
        'S003',
        'RM02'
    ),
    (
        'DEV04',
        'Projector',
        'Epson EB-L630U',
        'Working',
        'S0100',
        'RM02'
    ),
    (
        'DEV05',
        'Projector',
        'Epson X1',
        'Working',
        'S0113',
        'RM04'
    ),
    (
        'DEV06',
        'Computer',
        'Dell 3050',
        'Working',
        'S0126',
        'RM04'
    ),
    (
        'DEV07',
        'Computer',
        'Dell OptiPlex 7010',
        'Working',
        NULL,
        'RM05'
    ),
    (
        'DEV08',
        'Computer',
        'HP EliteOne 800',
        'Working',
        'S0152',
        'RM05'
    ),
    (
        'DEV09',
        'Kiosk',
        'HP EliteOne 800',
        'In Repair',
        'S0165',
        'RM06'
    ),
    (
        'DEV10',
        'Display',
        'Samsung QM75',
        'Working',
        'S0178',
        'RM07'
    ),
    (
        'DEV11',
        'Printer',
        'HP LaserJet M507',
        'Working',
        'S0191',
        'RM07'
    ),
    (
        'DEV12',
        'Document Camera',
        'Elmo MX-P3',
        'Working',
        'S0204',
        'RM08'
    ),
    (
        'DEV13',
        'Access Point',
        'Cisco Meraki MR46',
        'In Repair',
        'S0217',
        'RM08'
    ),
    (
        'DEV14',
        'Router',
        'Cisco R1',
        'Faulty',
        NULL,
        'RM08'
    ),
    (
        'DEV15',
        'Speaker System',
        'Bose FreeSpace',
        'Retired',
        'S0243',
        'RM09'
    ),
    (
        'DEV16',
        'Projector',
        'Epson EB-L630U',
        'Working',
        'S0256',
        'RM10'
    ),
    (
        'DEV17',
        'Projector',
        'Epson X1',
        'Working',
        'S0269',
        'RM10'
    ),
    (
        'DEV18',
        'Computer',
        'Dell 3050',
        'Working',
        'S0282',
        'RM11'
    ),
    (
        'DEV19',
        'Computer',
        'Dell OptiPlex 7010',
        'Working',
        'S0295',
        'RM12'
    ),
    (
        'DEV20',
        'Computer',
        'HP EliteOne 800',
        'Working',
        'S0308',
        'RM12'
    ),
    (
        'DEV21',
        'Kiosk',
        'HP EliteOne 800',
        'Working',
        NULL,
        'RM13'
    ),
    (
        'DEV22',
        'Display',
        'Samsung QM75',
        'Working',
        'S0334',
        'RM14'
    );

-- ticket: 24 rows
INSERT INTO
    ticket (
        ticket_id,
        title,
        description,
        created_at,
        priority,
        status,
        requester_id,
        category_id,
        room_id
    )
VALUES (
        'TK01',
        'Lab display issue',
        'Projector and computer are not connecting properly',
        '2026-11-01 09:00:00',
        'High',
        'In Progress',
        'RQ01',
        'CAT01',
        'RM01'
    ),
    (
        'TK02',
        'Network issue',
        'Router cannot connect to the network',
        '2026-11-02 09:00:00',
        'Medium',
        'Resolved',
        'RQ02',
        'CAT02',
        'RM02'
    ),
    (
        'TK03',
        'Login issue',
        'User cannot log in to an application',
        '2026-11-04 09:00:00',
        'Low',
        'Open',
        'RQ03',
        'CAT03',
        'RM03'
    ),
    (
        'TK04',
        'Projector issue',
        'Projector screen is flickering',
        '2026-11-05 09:00:00',
        'Medium',
        'Open',
        'RQ01',
        'CAT04',
        'RM01'
    ),
    (
        'TK05',
        'No wired network',
        'Ethernet port shows no link light.',
        '2026-08-25 12:00:00',
        'Low',
        'Resolved',
        'RQ04',
        'CAT02',
        'RM19'
    ),
    (
        'TK06',
        'Keyboard and mouse not working',
        'USB keyboard and mouse are not detected.',
        '2026-09-04 09:00:00',
        'High',
        'Closed',
        'RQ08',
        'CAT01',
        'RM06'
    ),
    (
        'TK07',
        'Keyboard and mouse not working',
        'Keyboard and mouse stopped responding on the instructor workstation right before an exam.',
        '2026-09-11 14:00:00',
        'Critical',
        'Closed',
        'RQ11',
        'CAT01',
        'RM04'
    ),
    (
        'TK08',
        'Display flickering',
        'Screen flickers and loses signal intermittently.',
        '2026-09-17 11:00:00',
        'High',
        'Resolved',
        'RQ16',
        'CAT04',
        'RM02'
    ),
    (
        'TK09',
        'Computer will not boot',
        'Lab computer shows a black screen after power on.',
        '2026-09-18 10:30:00',
        'Low',
        'Closed',
        'RQ18',
        'CAT01',
        'RM01'
    ),
    (
        'TK10',
        'Display flickering',
        'Both projectors flicker whenever they are switched to the laptop input.',
        '2026-09-20 11:15:00',
        'Low',
        'Resolved',
        'RQ11',
        'CAT04',
        'RM10'
    ),
    (
        'TK11',
        'Computer will not boot',
        'Computer beeps three times on power up and never reaches the login screen.',
        '2026-09-27 09:45:00',
        'Medium',
        'Closed',
        'RQ03',
        'CAT01',
        'RM11'
    ),
    (
        'TK12',
        'Wi-Fi drops in room',
        'Wireless connection drops every few minutes.',
        '2026-09-30 09:45:00',
        'Medium',
        'Closed',
        'RQ05',
        'CAT02',
        'RM19'
    ),
    (
        'TK13',
        'Password reset needed',
        'Requester is locked out of the lab login.',
        '2026-10-03 15:15:00',
        'Critical',
        'Closed',
        'RQ14',
        'CAT06',
        'RM16'
    ),
    (
        'TK14',
        'Projector not displaying',
        'Projector powers on but shows no input.',
        '2026-10-04 14:15:00',
        'Low',
        'Resolved',
        'RQ20',
        'CAT04',
        'RM04'
    ),
    (
        'TK15',
        'No wired network',
        'Wall jack at the front desk gives the laptop no network connection.',
        '2026-10-09 11:15:00',
        'High',
        'Resolved',
        'RQ20',
        'CAT02',
        'RM09'
    ),
    (
        'TK16',
        'Password reset needed',
        'Password expired and the reset email never arrived.',
        '2026-10-10 08:30:00',
        'Medium',
        'Closed',
        'RQ16',
        'CAT06',
        'RM20'
    ),
    (
        'TK17',
        'Computer overheating',
        'Machine shuts down after about 20 minutes of use.',
        '2026-10-12 11:30:00',
        'Medium',
        'In Progress',
        'RQ01',
        'CAT01',
        'RM05'
    ),
    (
        'TK18',
        'Display flickering',
        'Projected image flickers and turns green every few minutes.',
        '2026-10-16 09:00:00',
        'High',
        'In Progress',
        'RQ13',
        'CAT04',
        'RM01'
    ),
    (
        'TK19',
        'Keyboard and mouse not working',
        'Podium keyboard and mouse stopped working, so slides could not be advanced.',
        '2026-10-16 09:15:00',
        'Medium',
        'Closed',
        'RQ19',
        'CAT01',
        'RM04'
    ),
    (
        'TK20',
        'Card reader denies access',
        'Door card reader rejects valid staff cards.',
        '2026-11-06 16:45:00',
        'Medium',
        'Closed',
        'RQ02',
        'CAT06',
        'RM18'
    ),
    (
        'TK21',
        'Display flickering',
        'Left projector image flickers during long lectures and then cuts out.',
        '2026-11-14 15:30:00',
        'Medium',
        'In Progress',
        'RQ01',
        'CAT04',
        'RM10'
    ),
    (
        'TK22',
        'Projector not displaying',
        'Projector shows No Signal when the podium computer is connected.',
        '2026-11-15 08:15:00',
        'Medium',
        'In Progress',
        'RQ18',
        'CAT04',
        'RM01'
    ),
    (
        'TK23',
        'Keyboard and mouse not working',
        'Keyboard and mouse on lab station 2 do not respond after login.',
        '2026-11-20 14:15:00',
        'High',
        'In Progress',
        'RQ06',
        'CAT01',
        'RM05'
    ),
    (
        'TK24',
        'Projector not displaying',
        'Projector lamp is on but the laptop HDMI input shows a black screen.',
        '2026-11-20 17:30:00',
        'Medium',
        'Open',
        'RQ12',
        'CAT04',
        'RM01'
    );

-- ticket_device: 21 rows
INSERT INTO
    ticket_device (ticket_id, asset_tag)
VALUES ('TK01', 'DEV01'),
    ('TK01', 'DEV02'),
    ('TK02', 'DEV03'),
    ('TK04', 'DEV01'),
    ('TK06', 'DEV09'),
    ('TK07', 'DEV06'),
    ('TK08', 'DEV04'),
    ('TK09', 'DEV02'),
    ('TK10', 'DEV16'),
    ('TK10', 'DEV17'),
    ('TK11', 'DEV18'),
    ('TK14', 'DEV05'),
    ('TK17', 'DEV07'),
    ('TK17', 'DEV08'),
    ('TK18', 'DEV01'),
    ('TK19', 'DEV05'),
    ('TK19', 'DEV06'),
    ('TK21', 'DEV16'),
    ('TK22', 'DEV01'),
    ('TK23', 'DEV08'),
    ('TK24', 'DEV01');

-- assignment: 25 rows
INSERT INTO
    assignment (
        technician_id,
        ticket_id,
        date_assigned,
        hours_spent
    )
VALUES (
        'TE01',
        'TK01',
        '2026-11-01',
        1.0
    ),
    (
        'TE02',
        'TK01',
        '2026-11-01',
        2.0
    ),
    (
        'TE02',
        'TK02',
        '2026-11-02',
        1.5
    ),
    (
        'TE01',
        'TK04',
        '2026-11-05',
        0.0
    ),
    (
        'TE16',
        'TK05',
        '2026-08-25',
        2.0
    ),
    (
        'TE04',
        'TK06',
        '2026-09-05',
        0.5
    ),
    (
        'TE08',
        'TK07',
        '2026-09-11',
        0.5
    ),
    (
        'TE07',
        'TK08',
        '2026-09-17',
        1.0
    ),
    (
        'TE04',
        'TK09',
        '2026-09-19',
        1.0
    ),
    (
        'TE07',
        'TK10',
        '2026-09-20',
        4.5
    ),
    (
        'TE08',
        'TK11',
        '2026-09-27',
        3.0
    ),
    (
        'TE12',
        'TK12',
        '2026-09-30',
        1.0
    ),
    (
        'TE08',
        'TK12',
        '2026-10-01',
        3.0
    ),
    (
        'TE17',
        'TK13',
        '2026-10-04',
        1.0
    ),
    (
        'TE10',
        'TK14',
        '2026-10-05',
        0.5
    ),
    (
        'TE05',
        'TK15',
        '2026-10-09',
        1.5
    ),
    (
        'TE17',
        'TK16',
        '2026-10-10',
        4.5
    ),
    (
        'TE13',
        'TK16',
        '2026-10-11',
        2.0
    ),
    (
        'TE08',
        'TK17',
        '2026-10-12',
        0.5
    ),
    (
        'TE07',
        'TK18',
        '2026-10-16',
        1.5
    ),
    (
        'TE04',
        'TK19',
        '2026-10-18',
        2.0
    ),
    (
        'TE17',
        'TK20',
        '2026-11-06',
        1.5
    ),
    (
        'TE15',
        'TK21',
        '2026-11-14',
        0.0
    ),
    (
        'TE07',
        'TK22',
        '2026-11-17',
        0.5
    ),
    (
        'TE14',
        'TK23',
        '2026-11-20',
        2.5
    );

-- service_update: 25 rows
INSERT INTO
    service_update (
        update_id,
        updated_at,
        details,
        ticket_id,
        technician_id
    )
VALUES (
        'UP01',
        '2026-11-01 10:00:00',
        'Checked projector connections',
        'TK01',
        'TE01'
    ),
    (
        'UP02',
        '2026-11-01 12:00:00',
        'Tested computer display output',
        'TK01',
        'TE02'
    ),
    (
        'UP03',
        '2026-11-03 11:00:00',
        'Fixed router connection',
        'TK02',
        'TE02'
    ),
    (
        'UP04',
        '2026-08-26 08:00:00',
        'Restarted access point and checked logs',
        'TK05',
        'TE16'
    ),
    (
        'UP05',
        '2026-08-26 16:00:00',
        'Issue resolved; confirmed with requester',
        'TK05',
        'TE16'
    ),
    (
        'UP06',
        '2026-09-08 03:00:00',
        'Reseated RAM and ran hardware diagnostics',
        'TK06',
        'TE04'
    ),
    (
        'UP07',
        '2026-09-08 06:00:00',
        'Issue resolved; confirmed with requester',
        'TK06',
        'TE04'
    ),
    (
        'UP08',
        '2026-09-11 23:00:00',
        'Reseated RAM and ran hardware diagnostics',
        'TK07',
        'TE08'
    ),
    (
        'UP09',
        '2026-09-12 21:00:00',
        'Replaced faulty power supply',
        'TK07',
        'TE08'
    ),
    (
        'UP10',
        '2026-09-13 12:00:00',
        'Issue resolved; confirmed with requester',
        'TK07',
        'TE08'
    ),
    (
        'UP11',
        '2026-09-19 22:00:00',
        'Issue resolved; confirmed with requester',
        'TK08',
        'TE07'
    ),
    (
        'UP12',
        '2026-09-20 09:00:00',
        'Reseated RAM and ran hardware diagnostics',
        'TK09',
        'TE04'
    ),
    (
        'UP13',
        '2026-09-21 03:00:00',
        'Issue resolved; confirmed with requester',
        'TK09',
        'TE04'
    ),
    (
        'UP14',
        '2026-09-22 18:15:00',
        'Replaced HDMI cable',
        'TK10',
        'TE07'
    ),
    (
        'UP15',
        '2026-09-23 04:15:00',
        'Issue resolved; confirmed with requester',
        'TK10',
        'TE07'
    ),
    (
        'UP16',
        '2026-09-27 12:45:00',
        'Issue resolved; confirmed with requester',
        'TK11',
        'TE08'
    ),
    (
        'UP17',
        '2026-10-01 07:45:00',
        'Restarted access point and checked logs',
        'TK12',
        'TE08'
    ),
    (
        'UP18',
        '2026-10-01 21:45:00',
        'Replaced patch cable at wall port',
        'TK12',
        'TE08'
    ),
    (
        'UP19',
        '2026-10-02 04:45:00',
        'Issue resolved; confirmed with requester',
        'TK12',
        'TE12'
    ),
    (
        'UP20',
        '2026-10-06 19:00:00',
        'Issue resolved; confirmed with requester',
        'TK13',
        'TE17'
    ),
    (
        'UP21',
        '2026-10-05 16:00:00',
        'Replaced HDMI cable',
        'TK14',
        'TE10'
    ),
    (
        'UP22',
        '2026-10-07 22:00:00',
        'Issue resolved; confirmed with requester',
        'TK14',
        'TE10'
    ),
    (
        'UP23',
        '2026-10-10 00:15:00',
        'Issue resolved; confirmed with requester',
        'TK15',
        'TE05'
    ),
    (
        'UP24',
        '2026-10-12 16:00:00',
        'Issue resolved; confirmed with requester',
        'TK16',
        'TE13'
    ),
    (
        'UP25',
        '2026-10-13 17:30:00',
        'Reseated RAM and ran hardware diagnostics',
        'TK17',
        'TE08'
    );