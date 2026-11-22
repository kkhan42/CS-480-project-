DROP DATABASE IF EXISTS helpdesk;
CREATE DATABASE helpdesk;
USE helpdesk;

-- R1 - requester
CREATE TABLE requester (
    requester_id   VARCHAR(10)  NOT NULL,
    name           VARCHAR(80)  NOT NULL,
    campus_email   VARCHAR(100) NOT NULL,
    CONSTRAINT pk_requester PRIMARY KEY (requester_id),
    CONSTRAINT uq_requester_email UNIQUE (campus_email)
);

-- R2 - multivalued attribute {phone_number} of requester (+1 table)
CREATE TABLE requester_phone (
    requester_id   VARCHAR(10)  NOT NULL,
    phone_number   VARCHAR(20)  NOT NULL,
    CONSTRAINT pk_requester_phone PRIMARY KEY (requester_id, phone_number),
    CONSTRAINT fk_phone_requester FOREIGN KEY (requester_id)
        REFERENCES requester (requester_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- R3 - technician
CREATE TABLE technician (
    technician_id  VARCHAR(10)  NOT NULL,
    name           VARCHAR(80)  NOT NULL,
    work_email     VARCHAR(100) NOT NULL,
    CONSTRAINT pk_technician PRIMARY KEY (technician_id),
    CONSTRAINT uq_technician_email UNIQUE (work_email)
);

-- R4 - room, unique (building_code, room_number)
CREATE TABLE room (
    room_id        VARCHAR(10)  NOT NULL,
    building_code  VARCHAR(10)  NOT NULL,
    room_number    VARCHAR(10)  NOT NULL,
    CONSTRAINT pk_room PRIMARY KEY (room_id),
    CONSTRAINT uq_room_building_number UNIQUE (building_code, room_number)
);

-- R6 - issue_category, unique name
CREATE TABLE issue_category (
    category_id    VARCHAR(10)  NOT NULL,
    name           VARCHAR(40)  NOT NULL,
    description    VARCHAR(200) NOT NULL,
    CONSTRAINT pk_issue_category PRIMARY KEY (category_id),
    CONSTRAINT uq_category_name UNIQUE (name)
);

-- R5 + R11 - device; 1:N room -> device, FK on the N side
CREATE TABLE device (
    asset_tag       VARCHAR(10)  NOT NULL,
    type            VARCHAR(30)  NOT NULL,
    model           VARCHAR(60)  NOT NULL,
    current_status  VARCHAR(20)  NOT NULL,
    serial_number   VARCHAR(40)  NULL,         
    room_id         VARCHAR(10)  NOT NULL,      -- each device is in one room (R11)
    CONSTRAINT pk_device PRIMARY KEY (asset_tag),
    CONSTRAINT fk_device_room FOREIGN KEY (room_id)
        REFERENCES room (room_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_device_status
        CHECK (current_status IN ('Working', 'Faulty', 'In Repair', 'Retired'))
);

-- R7, R19, R20 - ticket; three 1:N FKs on the N side
CREATE TABLE ticket (
    ticket_id      VARCHAR(10)  NOT NULL,
    title          VARCHAR(100) NOT NULL,
    description    TEXT         NOT NULL,
    created_at     DATETIME     NOT NULL,
    priority       VARCHAR(10)  NOT NULL,
    status         VARCHAR(15)  NOT NULL DEFAULT 'Open',
    requester_id   VARCHAR(10)  NOT NULL,       -- R9: exactly one requester
    category_id    VARCHAR(10)  NOT NULL,       -- R10: exactly one category
    room_id        VARCHAR(10)  NOT NULL,       -- R12: exactly one room
    CONSTRAINT pk_ticket PRIMARY KEY (ticket_id),
    CONSTRAINT fk_ticket_requester FOREIGN KEY (requester_id)
        REFERENCES requester (requester_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_ticket_category FOREIGN KEY (category_id)
        REFERENCES issue_category (category_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_ticket_room FOREIGN KEY (room_id)
        REFERENCES room (room_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ck_ticket_priority
        CHECK (priority IN ('Low', 'Medium', 'High', 'Critical')),
    CONSTRAINT ck_ticket_status
        CHECK (status IN ('Open', 'In Progress', 'Resolved', 'Closed'))
);

-- R13 - M:N ticket <-> device (+1 table keyed by both FKs)
CREATE TABLE ticket_device (
    ticket_id      VARCHAR(10)  NOT NULL,
    asset_tag      VARCHAR(10)  NOT NULL,
    CONSTRAINT pk_ticket_device PRIMARY KEY (ticket_id, asset_tag),
    CONSTRAINT fk_td_ticket FOREIGN KEY (ticket_id)
        REFERENCES ticket (ticket_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_td_device FOREIGN KEY (asset_tag)
        REFERENCES device (asset_tag)
        ON DELETE RESTRICT ON UPDATE CASCADE    -- keep repair history
);

-- R14-R16 - M:N technician <-> ticket with attributes (+1 table)
CREATE TABLE assignment (
    technician_id  VARCHAR(10)   NOT NULL,
    ticket_id      VARCHAR(10)   NOT NULL,
    date_assigned  DATE          NOT NULL,
    hours_spent    DECIMAL(5,1)  NOT NULL DEFAULT 0.0,   -- R16: may start at 0
    CONSTRAINT pk_assignment PRIMARY KEY (technician_id, ticket_id),  -- R14: unique pair
    CONSTRAINT fk_assign_technician FOREIGN KEY (technician_id)
        REFERENCES technician (technician_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_assign_ticket FOREIGN KEY (ticket_id)
        REFERENCES ticket (ticket_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT ck_assign_hours CHECK (hours_spent >= 0)               -- R15
);

-- R8, R20 + R17, R18 - service_update; two 1:N FKs on the N side
CREATE TABLE service_update (
    update_id      VARCHAR(10)  NOT NULL,
    updated_at     DATETIME     NOT NULL,       -- "timestamp" in the ER diagram
    details        TEXT         NOT NULL,
    ticket_id      VARCHAR(10)  NOT NULL,       -- R17: exactly one ticket
    technician_id  VARCHAR(10)  NOT NULL,       -- R18: exactly one technician
    CONSTRAINT pk_service_update PRIMARY KEY (update_id),
    CONSTRAINT fk_update_ticket FOREIGN KEY (ticket_id)
        REFERENCES ticket (ticket_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_update_technician FOREIGN KEY (technician_id)
        REFERENCES technician (technician_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);
