USE library_portfolio;
CREATE OR REPLACE VIEW catalogue AS
SELECT r.id,r.title,a.name AS author,p.name AS publisher,c.name AS category,t.name AS resource_type,s.floor_no,s.location,d.url,
CASE WHEN EXISTS (SELECT 1 FROM loan l WHERE l.resource_id=r.id AND l.checkin_date IS NULL) THEN 'Unavailable' ELSE 'Available' END AS availability
FROM resource r JOIN author a ON a.id=r.author_id JOIN publisher p ON p.id=r.publisher_id JOIN category c ON c.id=r.category_id JOIN resource_type t ON t.id=r.type_id LEFT JOIN physical_resource ph ON ph.resource_id=r.id LEFT JOIN shelf s ON s.id=ph.shelf_id LEFT JOIN digital_resource d ON d.resource_id=r.id;
SELECT * FROM catalogue WHERE category='Mathematics';
WITH counts AS (SELECT r.id,r.title,COUNT(l.id) AS loans FROM resource r LEFT JOIN loan l ON l.resource_id=r.id GROUP BY r.id,r.title)
SELECT *, DENSE_RANK() OVER (ORDER BY loans DESC) AS popularity_rank FROM counts;
SELECT DATE_FORMAT(checkout_date,'%Y-%m') AS month, COUNT(*) AS loans FROM loan GROUP BY month ORDER BY month;
SELECT id,display_name FROM library_user u WHERE EXISTS (SELECT 1 FROM loan l WHERE l.user_id=u.id AND l.penalty_id IS NOT NULL AND l.paid=0);
SELECT u.id,SUM(p.amount) AS outstanding FROM library_user u JOIN loan l ON l.user_id=u.id JOIN penalty p ON p.id=l.penalty_id WHERE l.paid=0 GROUP BY u.id;
SELECT * FROM loan WHERE checkin_date<checkout_date;
SELECT resource_id,COUNT(*) AS open_loans FROM loan WHERE checkin_date IS NULL GROUP BY resource_id HAVING COUNT(*)>1;
