-- ============================================================
-- Construction Project Tracking Database System
-- File: 02_insert_data.sql
-- Description: Inserts sample data into all tables
-- ============================================================

USE construction_tracking_db;

-- ============================================================
-- Insert into Projects (6 records)
-- ============================================================
INSERT INTO Projects (project_id, project_name, location, start_date, end_date, budget) VALUES
(1, 'Skyline Tower',          'Mumbai, Maharashtra',        '2025-01-15', '2026-06-30', 15000000.00),
(2, 'Green Valley Residency', 'Pune, Maharashtra',          '2025-03-01', '2026-12-31', 8500000.00),
(3, 'Metro Bridge Extension', 'Delhi, NCR',                 '2025-02-10', '2026-08-15', 22000000.00),
(4, 'Sunrise Mall',           'Bangalore, Karnataka',       '2025-05-20', '2027-03-31', 35000000.00),
(5, 'Highway NH-48 Upgrade',  'Jaipur, Rajasthan',          '2025-04-01', '2026-10-01', 12000000.00),
(6, 'Lakeview Apartments',    'Hyderabad, Telangana',       '2025-06-15', '2027-01-15', 9500000.00);

-- ============================================================
-- Insert into Workers (8 records)
-- ============================================================
INSERT INTO Workers (worker_id, worker_name, role, phone) VALUES
(1, 'Rajesh Kumar',    'Site Engineer',        '9876543210'),
(2, 'Amit Sharma',     'Mason',                '9876543211'),
(3, 'Priya Patel',     'Architect',            '9876543212'),
(4, 'Suresh Yadav',    'Electrician',          '9876543213'),
(5, 'Meena Devi',      'Plumber',              '9876543214'),
(6, 'Vikram Singh',    'Crane Operator',       '9876543215'),
(7, 'Anita Deshmukh',  'Project Manager',      '9876543216'),
(8, 'Ravi Teja',       'Carpenter',            '9876543217');

-- ============================================================
-- Insert into Materials (7 records)
-- ============================================================
INSERT INTO Materials (material_id, material_name, quantity, cost) VALUES
(1, 'Cement (50kg bags)',      500,    350.00),
(2, 'Steel Rods (per ton)',    25,     55000.00),
(3, 'Bricks (per 1000)',       200,    6500.00),
(4, 'Sand (per cubic meter)',  150,    1200.00),
(5, 'Paint (per litre)',       300,    450.00),
(6, 'Tiles (per box)',         120,    1800.00),
(7, 'Electrical Wire (100m)',  80,     2500.00);

-- ============================================================
-- Insert into Tasks (10 records)
-- ============================================================
INSERT INTO Tasks (task_id, project_id, task_name, status, deadline) VALUES
(1,  1, 'Foundation Work',      'Completed',    '2025-04-30'),
(2,  1, 'Structural Framing',   'In Progress',  '2025-09-15'),
(3,  1, 'Electrical Wiring',    'Pending',       '2025-12-01'),
(4,  2, 'Site Clearing',        'Completed',    '2025-05-15'),
(5,  2, 'Plumbing Installation','In Progress',  '2025-08-20'),
(6,  3, 'Pillar Construction',  'In Progress',  '2025-07-30'),
(7,  3, 'Road Surfacing',       'Pending',       '2026-01-15'),
(8,  4, 'Blueprint Approval',   'Completed',    '2025-06-30'),
(9,  4, 'Excavation',           'In Progress',  '2025-10-01'),
(10, 5, 'Asphalt Laying',       'On Hold',      '2025-09-30');

-- ============================================================
-- Insert into Assignments (12 records)
-- ============================================================
INSERT INTO Assignments (assignment_id, worker_id, task_id) VALUES
(1,  1, 1),   -- Rajesh Kumar   -> Foundation Work (Skyline Tower)
(2,  2, 1),   -- Amit Sharma    -> Foundation Work (Skyline Tower)
(3,  3, 8),   -- Priya Patel    -> Blueprint Approval (Sunrise Mall)
(4,  4, 3),   -- Suresh Yadav   -> Electrical Wiring (Skyline Tower)
(5,  5, 5),   -- Meena Devi     -> Plumbing Installation (Green Valley)
(6,  6, 6),   -- Vikram Singh   -> Pillar Construction (Metro Bridge)
(7,  7, 2),   -- Anita Deshmukh -> Structural Framing (Skyline Tower)
(8,  1, 6),   -- Rajesh Kumar   -> Pillar Construction (Metro Bridge)
(9,  2, 9),   -- Amit Sharma    -> Excavation (Sunrise Mall)
(10, 8, 2),   -- Ravi Teja      -> Structural Framing (Skyline Tower)
(11, 4, 7),   -- Suresh Yadav   -> Road Surfacing (Metro Bridge)
(12, 7, 9);   -- Anita Deshmukh -> Excavation (Sunrise Mall)

-- ============================================================
-- Verification: Display record counts
-- ============================================================
SELECT 'Projects' AS TableName, COUNT(*) AS RecordCount FROM Projects
UNION ALL
SELECT 'Workers', COUNT(*) FROM Workers
UNION ALL
SELECT 'Materials', COUNT(*) FROM Materials
UNION ALL
SELECT 'Tasks', COUNT(*) FROM Tasks
UNION ALL
SELECT 'Assignments', COUNT(*) FROM Assignments;
