-- ============================================================
-- Construction Project Tracking Database System
-- File: 01_create_tables.sql
-- Description: Creates all database tables with constraints
-- ============================================================

-- Create the database
CREATE DATABASE IF NOT EXISTS construction_tracking_db;
USE construction_tracking_db;

-- ============================================================
-- Table 1: Projects
-- Stores information about construction projects
-- ============================================================
CREATE TABLE Projects (
    project_id      INT             PRIMARY KEY     AUTO_INCREMENT,
    project_name    VARCHAR(100)    NOT NULL,
    location        VARCHAR(150)    NOT NULL,
    start_date      DATE            NOT NULL,
    end_date        DATE,
    budget          DECIMAL(15,2)   NOT NULL        CHECK (budget > 0),
    
    CONSTRAINT chk_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

-- ============================================================
-- Table 2: Workers
-- Stores information about construction workers
-- ============================================================
CREATE TABLE Workers (
    worker_id       INT             PRIMARY KEY     AUTO_INCREMENT,
    worker_name     VARCHAR(100)    NOT NULL,
    role            VARCHAR(50)     NOT NULL,
    phone           VARCHAR(15)     NOT NULL        UNIQUE
);

-- ============================================================
-- Table 3: Materials
-- Stores information about construction materials
-- ============================================================
CREATE TABLE Materials (
    material_id     INT             PRIMARY KEY     AUTO_INCREMENT,
    material_name   VARCHAR(100)    NOT NULL,
    quantity        INT             NOT NULL        CHECK (quantity >= 0),
    cost            DECIMAL(12,2)   NOT NULL        CHECK (cost >= 0)
);

-- ============================================================
-- Table 4: Tasks
-- Stores tasks associated with specific projects
-- Foreign Key: project_id references Projects(project_id)
-- ============================================================
CREATE TABLE Tasks (
    task_id         INT             PRIMARY KEY     AUTO_INCREMENT,
    project_id      INT             NOT NULL,
    task_name       VARCHAR(100)    NOT NULL,
    status          ENUM('Pending', 'In Progress', 'Completed', 'On Hold')
                                    NOT NULL        DEFAULT 'Pending',
    deadline        DATE            NOT NULL,
    
    CONSTRAINT fk_task_project
        FOREIGN KEY (project_id) REFERENCES Projects(project_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================================
-- Table 5: Assignments
-- Junction table for Many-to-Many relationship between
-- Workers and Tasks
-- Foreign Keys: worker_id, task_id
-- ============================================================
CREATE TABLE Assignments (
    assignment_id   INT             PRIMARY KEY     AUTO_INCREMENT,
    worker_id       INT             NOT NULL,
    task_id         INT             NOT NULL,
    
    CONSTRAINT fk_assignment_worker
        FOREIGN KEY (worker_id) REFERENCES Workers(worker_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    CONSTRAINT fk_assignment_task
        FOREIGN KEY (task_id) REFERENCES Tasks(task_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    -- Ensure a worker is not assigned to the same task twice
    CONSTRAINT uq_worker_task UNIQUE (worker_id, task_id)
);

-- ============================================================
-- Verification: Show all created tables
-- ============================================================
SHOW TABLES;
