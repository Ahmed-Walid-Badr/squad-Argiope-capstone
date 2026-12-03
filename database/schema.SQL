PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS applications;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;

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

-- Query 2
SELECT projects.title, COUNT(applications.id) AS total_applications
FROM projects
LEFT JOIN applications ON applications.project_id = projects.id
GROUP BY projects.id, projects.title;

-- Query 3
SELECT projects.title, applications.status
FROM applications
JOIN projects ON projects.id = applications.project_id
WHERE applications.applicant_id = 3;