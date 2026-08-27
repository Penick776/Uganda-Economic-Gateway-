INSERT INTO users (full_name, user_type)
VALUES
('Lucian Drake', 'Graduate'),
('Malaika Jane', 'Student'),
('Okello Marvin', 'Graduate'),
('Nakato Sarah', 'Student'),
('Mugisha David', 'Graduate');

INSERT INTO jobs (job_title, company_name, created_at)
VALUES
('Software Developer', 'Tech Uganda', '2026-01-10'),
('Data Analyst', 'Uganda Analytics Ltd', '2026-01-15'),
('IT Support Officer', 'Digital Solutions Uganda', '2026-02-05'),
('Web Developer', 'Kampala Digital', '2026-02-18'),
('Database Administrator', 'ICT Services Ltd', '2026-03-03'),
('Software Engineer', 'Tech Uganda', '2026-03-12');

INSERT INTO applications
(user_id, job_id, applied_at, status)
VALUES
(1, 1, '2026-01-12', 'Applied'),
(2, 1, '2026-01-13', 'Hired'),
(3, 1, '2026-01-14', 'Applied'),
(4, 2, '2026-01-20', 'Applied'),
(5, 2, '2026-01-22', 'Rejected'),
(1, 3, '2026-02-07', 'Applied'),
(2, 3, '2026-02-09', 'Hired'),
(3, 4, '2026-02-20', 'Applied'),
(4, 5, '2026-03-05', 'Applied'),
(5, 5, '2026-03-07', 'Hired'),
(1, 6, '2026-03-15', 'Applied'),
(3, 6, '2026-03-18', 'Applied');