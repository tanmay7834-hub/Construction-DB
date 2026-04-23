-- ============================================================
-- Construction Project Tracking Database System
-- File: 03_queries.sql
-- Description: Useful SELECT queries with JOINs, GROUP BY,
--              WHERE conditions, and aggregate functions
-- ============================================================

USE construction_tracking_db;

-- ============================================================
-- QUERY 1: List all projects with their details
-- Type: Simple SELECT
-- ============================================================
SELECT 
    project_id,
    project_name,
    location,
    start_date,
    end_date,
    FORMAT(budget, 2) AS budget_formatted
FROM Projects
ORDER BY start_date;

-- ============================================================
-- QUERY 2: List all tasks along with their project names
-- Type: INNER JOIN
-- ============================================================
SELECT 
    t.task_id,
    t.task_name,
    p.project_name,
    t.status,
    t.deadline
FROM Tasks t
INNER JOIN Projects p ON t.project_id = p.project_id
ORDER BY p.project_name, t.deadline;

-- ============================================================
-- QUERY 3: List all worker assignments with task and project details
-- Type: Multiple JOINs
-- ============================================================
SELECT 
    w.worker_name,
    w.role,
    t.task_name,
    p.project_name,
    t.status AS task_status
FROM Assignments a
INNER JOIN Workers w ON a.worker_id = w.worker_id
INNER JOIN Tasks t ON a.task_id = t.task_id
INNER JOIN Projects p ON t.project_id = p.project_id
ORDER BY w.worker_name;

-- ============================================================
-- QUERY 4: Count the number of tasks per project
-- Type: GROUP BY with COUNT
-- ============================================================
SELECT 
    p.project_name,
    COUNT(t.task_id) AS total_tasks
FROM Projects p
LEFT JOIN Tasks t ON p.project_id = t.project_id
GROUP BY p.project_name
ORDER BY total_tasks DESC;

-- ============================================================
-- QUERY 5: Count workers assigned per task
-- Type: GROUP BY with COUNT
-- ============================================================
SELECT 
    t.task_name,
    p.project_name,
    COUNT(a.worker_id) AS workers_assigned
FROM Tasks t
INNER JOIN Projects p ON t.project_id = p.project_id
LEFT JOIN Assignments a ON t.task_id = a.task_id
GROUP BY t.task_id, t.task_name, p.project_name
ORDER BY workers_assigned DESC;

-- ============================================================
-- QUERY 6: Find tasks that are still pending
-- Type: WHERE with condition
-- ============================================================
SELECT 
    t.task_id,
    t.task_name,
    p.project_name,
    t.deadline
FROM Tasks t
INNER JOIN Projects p ON t.project_id = p.project_id
WHERE t.status = 'Pending'
ORDER BY t.deadline;

-- ============================================================
-- QUERY 7: Total budget of all projects
-- Type: Aggregate function (SUM)
-- ============================================================
SELECT 
    COUNT(*) AS total_projects,
    FORMAT(SUM(budget), 2) AS total_budget,
    FORMAT(AVG(budget), 2) AS average_budget,
    FORMAT(MAX(budget), 2) AS highest_budget,
    FORMAT(MIN(budget), 2) AS lowest_budget
FROM Projects;

-- ============================================================
-- QUERY 8: Calculate total material cost
-- Type: Aggregate function (SUM) with computed column
-- ============================================================
SELECT 
    material_name,
    quantity,
    FORMAT(cost, 2) AS unit_cost,
    FORMAT(quantity * cost, 2) AS total_cost
FROM Materials
ORDER BY (quantity * cost) DESC;

-- ============================================================
-- QUERY 9: Total cost of all materials combined
-- Type: SUM aggregate
-- ============================================================
SELECT 
    FORMAT(SUM(quantity * cost), 2) AS grand_total_material_cost
FROM Materials;

-- ============================================================
-- QUERY 10: Find workers working on more than one task
-- Type: GROUP BY with HAVING
-- ============================================================
SELECT 
    w.worker_name,
    w.role,
    COUNT(a.task_id) AS tasks_assigned
FROM Workers w
INNER JOIN Assignments a ON w.worker_id = a.worker_id
GROUP BY w.worker_id, w.worker_name, w.role
HAVING COUNT(a.task_id) > 1
ORDER BY tasks_assigned DESC;

-- ============================================================
-- QUERY 11: List projects with their completion status summary
-- Type: GROUP BY with conditional COUNT
-- ============================================================
SELECT 
    p.project_name,
    COUNT(t.task_id) AS total_tasks,
    SUM(CASE WHEN t.status = 'Completed' THEN 1 ELSE 0 END) AS completed,
    SUM(CASE WHEN t.status = 'In Progress' THEN 1 ELSE 0 END) AS in_progress,
    SUM(CASE WHEN t.status = 'Pending' THEN 1 ELSE 0 END) AS pending,
    SUM(CASE WHEN t.status = 'On Hold' THEN 1 ELSE 0 END) AS on_hold
FROM Projects p
LEFT JOIN Tasks t ON p.project_id = t.project_id
GROUP BY p.project_name
ORDER BY p.project_name;

-- ============================================================
-- QUERY 12: Find tasks with upcoming deadlines (next 90 days)
-- Type: WHERE with date comparison
-- ============================================================
SELECT 
    t.task_name,
    p.project_name,
    t.status,
    t.deadline,
    DATEDIFF(t.deadline, CURDATE()) AS days_remaining
FROM Tasks t
INNER JOIN Projects p ON t.project_id = p.project_id
WHERE t.deadline BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 90 DAY)
  AND t.status != 'Completed'
ORDER BY t.deadline;

-- ============================================================
-- QUERY 13: List workers who are NOT assigned to any task
-- Type: LEFT JOIN with NULL check
-- ============================================================
SELECT 
    w.worker_id,
    w.worker_name,
    w.role,
    w.phone
FROM Workers w
LEFT JOIN Assignments a ON w.worker_id = a.worker_id
WHERE a.assignment_id IS NULL;

-- ============================================================
-- QUERY 14: Projects with budget greater than average
-- Type: Subquery with WHERE
-- ============================================================
SELECT 
    project_name,
    location,
    FORMAT(budget, 2) AS budget
FROM Projects
WHERE budget > (SELECT AVG(budget) FROM Projects)
ORDER BY budget DESC;

-- ============================================================
-- QUERY 15: Comprehensive project dashboard view
-- Type: Multiple JOINs with aggregates
-- ============================================================
SELECT 
    p.project_name,
    p.location,
    FORMAT(p.budget, 2) AS budget,
    p.start_date,
    p.end_date,
    COUNT(DISTINCT t.task_id) AS total_tasks,
    COUNT(DISTINCT a.worker_id) AS total_workers
FROM Projects p
LEFT JOIN Tasks t ON p.project_id = t.project_id
LEFT JOIN Assignments a ON t.task_id = a.task_id
GROUP BY p.project_id, p.project_name, p.location, p.budget, p.start_date, p.end_date
ORDER BY p.project_name;
