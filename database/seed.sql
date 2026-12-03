PRAGMA foreign_keys = ON;

DELETE FROM absence;
DELETE FROM reservation;
DELETE FROM complaint;
DELETE FROM maintenance_request;
UPDATE house SET landlord_id = NULL;
DELETE FROM "user";
DELETE FROM room;
DELETE FROM shared_space;
DELETE FROM house;
DELETE FROM sqlite_sequence;

INSERT INTO house (id, name, address) VALUES (1, 'Haven House', '14 Linden Street');

INSERT INTO room (id, house_id, name) VALUES
(1, 1, 'Room 1'), (2, 1, 'Room 2'), (3, 1, 'Room 3'),
(4, 1, 'Room 4'), (5, 1, 'Room 5'), (6, 1, 'Room 6');

INSERT INTO shared_space (id, house_id, name) VALUES
(1, 1, 'Kitchen'), (2, 1, 'Living room'), (3, 1, 'Laundry room');

INSERT INTO "user" (id, room_id, username, email, password, role) VALUES
(1, NULL, 'mark_landlord', 'mark@haven.test', 'x', 'landlord'),
(2, 1, 'linda', 'linda@student.test', 'x', 'tenant'),
(3, 2, 'tom',   'tom@student.test',   'x', 'tenant'),
(4, 3, 'sara',  'sara@student.test',  'x', 'tenant'),
(5, 4, 'ben',   'ben@student.test',   'x', 'tenant'),
(6, 5, 'mia',   'mia@student.test',   'x', 'tenant'),
(7, 6, 'noah',  'noah@student.test',  'x', 'tenant');

UPDATE house SET landlord_id = 1 WHERE id = 1;

INSERT INTO maintenance_request
(user_id, title, location, category, urgency, description, status, created_at, resolved_at) VALUES
(2, 'Radiator not heating',     'Room 1',   'heating',     'urgent', 'Stays cold all day',  'completed',   '2026-10-05 09:12', '2026-10-08 15:00'),
(3, 'Leaking tap',              'Bathroom', 'plumbing',    'normal', 'Drips constantly',    'completed',   '2026-10-07 18:30', '2026-10-09 11:00'),
(4, 'Hallway light flickers',   'Hallway',  'electricity', 'low',    'Flickers at night',   'completed',   '2026-10-12 20:15', '2026-10-14 10:30'),
(5, 'Broken chair',             'Room 4',   'furniture',   'low',    'Leg is loose',        'in_progress', '2026-10-20 21:00', NULL),
(6, 'Window does not close',    'Room 5',   'other',       'normal', 'Handle is stuck',     'completed',   '2026-10-22 08:45', '2026-10-30 14:00'),
(7, 'No hot water',             'Bathroom', 'plumbing',    'urgent', 'Since this morning',  'completed',   '2026-11-02 07:30', '2026-11-03 09:00'),
(2, 'Heating makes loud noise', 'Room 1',   'heating',     'normal', 'Banging at night',    'in_progress', '2026-11-10 19:20', NULL),
(3, 'Socket not working',       'Room 2',   'electricity', 'normal', 'Left of the desk',    'reviewed',    '2026-11-18 16:40', NULL),
(4, 'Kitchen tap dripping',     'Kitchen',  'plumbing',    'low',    'Slow drip',           'unseen',      '2026-11-20 12:05', NULL),
(6, 'Radiator cold',            'Room 5',   'heating',     'urgent', 'No heat since Monday','unseen',      '2026-11-23 22:10', NULL),
(5, 'Door lock is stiff',       'Room 4',   'other',       'normal', 'Hard to turn the key','completed',   '2026-11-05 10:00', '2026-11-06 16:20'),
(7, 'Dishwasher does not drain','Kitchen',  'other',       'normal', 'Water stays inside',  'unseen',      '2026-11-24 18:00', NULL),
(NULL, 'Broken lamp',           'Hallway',  'electricity', 'low',    'Bulb socket is loose','unseen',      '2026-12-01 09:30', NULL);

INSERT INTO complaint
(reporter_id, about_user_id, description, landlord_note, status, created_at) VALUES
(3, 5, 'Loud music after midnight',           'Spoke to Ben, agreed on quiet hours', 'done',        '2026-10-15 23:50'),
(4, 7, 'Dishes left in the kitchen for days', NULL,                                  'in_progress', '2026-11-08 14:10'),
(6, 3, 'Laundry room left in a mess',         NULL,                                  'new',         '2026-11-19 09:30'),
(2, 5, 'Loud music again on weekdays',        NULL,                                  'new',         '2026-11-22 22:40');

INSERT INTO reservation (user_id, space_id, start_time, end_time) VALUES
(2, 1, '2026-12-04 18:00', '2026-12-04 20:00'),
(3, 3, '2026-12-04 10:00', '2026-12-04 11:30'),
(4, 2, '2026-12-05 19:00', '2026-12-05 22:00'),
(5, 3, '2026-12-06 09:00', '2026-12-06 10:30'),
(6, 1, '2026-12-06 18:30', '2026-12-06 20:30'),
(7, 3, '2026-12-07 10:00', '2026-12-07 11:30'),
(2, 1, '2026-12-07 18:00', '2026-12-07 20:00'),
(3, 1, '2026-12-08 18:00', '2026-12-08 19:30'),
(4, 1, '2026-12-09 18:00', '2026-12-09 20:00'),
(5, 2, '2026-12-10 20:00', '2026-12-10 23:00');

INSERT INTO absence (user_id, start_date, end_date, note) VALUES
(3, '2026-11-28', '2026-12-06', 'Visiting family'),
(7, '2026-12-02', '2026-12-05', 'Short trip'),
(4, '2026-12-19', '2027-01-04', 'Christmas at home'),
(2, '2026-12-20', '2027-01-05', 'Holidays'),
(6, '2026-12-22', '2027-01-02', NULL);