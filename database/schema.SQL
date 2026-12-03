PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS applications;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS user_track_progress;
DROP TABLE IF EXISTS roadmap_steps;
DROP TABLE IF EXISTS career_tracks;

-- CS Pathfinder

CREATE TABLE career_tracks (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL UNIQUE,
    description TEXT NOT NULL
);

CREATE TABLE roadmap_steps (
    id INTEGER PRIMARY KEY,
    track_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    description TEXT NOT NULL,
    step_order INTEGER NOT NULL,
    FOREIGN KEY (track_id) REFERENCES career_tracks(id),
    UNIQUE (track_id, step_order)
);

CREATE TABLE user_track_progress (
    id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    step_id INTEGER NOT NULL,
    status TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (step_id) REFERENCES roadmap_steps(id),
    UNIQUE (user_id, step_id)
);

-- project marketplace 
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    role TEXT NOT NULL
);

CREATE TABLE projects (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    creator_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    status TEXT NOT NULL,
    FOREIGN KEY (creator_id) REFERENCES users(id)
);

CREATE TABLE applications (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    project_id INTEGER NOT NULL,
    applicant_id INTEGER NOT NULL,
    status TEXT NOT NULL,
    UNIQUE (project_id, applicant_id),
    FOREIGN KEY (project_id) REFERENCES projects(id),
    FOREIGN KEY (applicant_id) REFERENCES users(id)
);

-- experiment cs pathfinder

INSERT INTO career_tracks (id, title, description) VALUES
(1, 'Frontend Development', 'Build interactive and responsive websites.'),
(2, 'Backend Development', 'Build server-side applications and APIs.'),
(3, 'Cybersecurity', 'Learn how to protect systems and networks.');

INSERT INTO roadmap_steps
(id, track_id, title, description, step_order) VALUES
(1, 1, 'HTML & CSS', 'Learn website structure and styling.', 1),
(2, 1, 'JavaScript', 'Learn programming and DOM manipulation.', 2),
(3, 1, 'React', 'Build interactive user interfaces.', 3),

(4, 2, 'Programming Basics', 'Learn programming fundamentals.', 1),
(5, 2, 'SQL & Databases', 'Learn database design and SQL.', 2),
(6, 2, 'Node.js', 'Learn backend development with Node.js.', 3),

(7, 3, 'Networking Basics', 'Understand computer networks.', 1),
(8, 3, 'Linux Fundamentals', 'Learn Linux commands and systems.', 2),
(9, 3, 'Security Fundamentals', 'Learn basic security concepts.', 3);

INSERT INTO user_track_progress (user_id, step_id, status) VALUES
(2, 1, 'completed'),
(2, 2, 'in_progress'),
(3, 4, 'completed');

-- project marketplace
INSERT INTO users (full_name, email, role) VALUES
    ('Mahmoud Waleed', 'mahmoud00m99@gmail.com', 'creator'),
    ('Ahmed Walid', 'ahmedwalid12208@gmail.com', 'explorer'),
    ('Youssef Mohamed', 'yoyomosman2015@gmail.com', 'explorer');

INSERT INTO projects (creator_id, title, status) VALUES
    (1, 'SkillBridge - Student Skill Exchange Platform', 'open'),
    (1, 'TrackMate - Smart Career Roadmap Planner', 'open'),
    (1, 'CampusConnect - University Events & Clubs Hub', 'open');

INSERT INTO applications (project_id, applicant_id, status) VALUES
    (1, 2, 'accepted'),
    (1, 3, 'pending'),
    (2, 3, 'pending');



-- Query 1
SELECT projects.title, users.full_name AS creator
FROM projects           
JOIN users ON users.id = projects.creator_id      
WHERE projects.status = 'open';

SELECT title, description, step_order
FROM roadmap_steps
WHERE track_id = 1
ORDER BY step_order;

-- Query 2
SELECT projects.title, COUNT(applications.id) AS total_applications
FROM projects
LEFT JOIN applications ON applications.project_id = projects.id
GROUP BY projects.id, projects.title;

SELECT roadmap_steps.title, user_track_progress.status
FROM user_track_progress
JOIN roadmap_steps
ON roadmap_steps.id = user_track_progress.step_id
WHERE user_track_progress.user_id = 2;

-- Query 3
SELECT projects.title, applications.status
FROM applications
JOIN projects ON projects.id = applications.project_id
WHERE applications.applicant_id = 3;

SELECT title, description
FROM career_tracks;