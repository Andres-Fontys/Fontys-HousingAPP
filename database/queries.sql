SELECT LOWER(category) AS category, COUNT(*) AS open_requests
FROM maintenance_request
WHERE status != 'completed'
GROUP BY LOWER(category)
ORDER BY open_requests DESC;

SELECT m.title, m.location, COALESCE(u.username, 'anonymous') AS reported_by,
       m.status, m.created_at
FROM maintenance_request m
LEFT JOIN "user" u ON u.id = m.user_id
WHERE m.status != 'completed' AND m.urgency = 'urgent'
ORDER BY m.created_at;

SELECT urgency, COUNT(*) AS total
FROM maintenance_request
GROUP BY urgency;

SELECT LOWER(category) AS category,
       ROUND(AVG(julianday(resolved_at) - julianday(created_at)), 1) AS avg_days
FROM maintenance_request
WHERE status = 'completed'
GROUP BY LOWER(category)
ORDER BY avg_days DESC;

SELECT urgency,
       ROUND(AVG(julianday(resolved_at) - julianday(created_at)), 1) AS avg_days
FROM maintenance_request
WHERE status = 'completed'
GROUP BY urgency;

SELECT m.title, m.urgency, COALESCE(u.username, 'anonymous') AS reported_by,
       m.created_at
FROM maintenance_request m
LEFT JOIN "user" u ON u.id = m.user_id
WHERE m.status != 'completed' AND m.created_at < date('now', '-7 days')
ORDER BY m.created_at;

SELECT r.name AS room, u.username, a.start_date, a.end_date
FROM absence a
JOIN "user" u ON u.id = a.user_id
JOIN room r ON r.id = u.room_id
WHERE date('now') BETWEEN a.start_date AND a.end_date;

SELECT u.username,
       SUM(julianday(a.end_date) - julianday(a.start_date) + 1) AS days_away
FROM absence a
JOIN "user" u ON u.id = a.user_id
GROUP BY u.id
ORDER BY days_away DESC;

SELECT SUM(julianday(end_date) - julianday(start_date) + 1) AS room_days_saved
FROM absence;

SELECT s.name, COUNT(*) AS bookings
FROM reservation r
JOIN shared_space s ON s.id = r.space_id
GROUP BY s.id
ORDER BY bookings DESC;

SELECT u.username AS complained_about, COUNT(*) AS complaints
FROM complaint c
JOIN "user" u ON u.id = c.about_user_id
GROUP BY u.id
ORDER BY complaints DESC;

SELECT status, COUNT(*) AS total
FROM complaint
GROUP BY status;

SELECT status, COUNT(*) AS total
FROM maintenance_request
GROUP BY status
ORDER BY CASE status
    WHEN 'unseen' THEN 1
    WHEN 'reviewed' THEN 2
    WHEN 'in_progress' THEN 3
    WHEN 'completed' THEN 4
END;