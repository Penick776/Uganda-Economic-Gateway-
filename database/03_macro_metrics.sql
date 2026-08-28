-- ============================================
-- DIRAC - MACRO METRICS
-- Jobs-to-Application Report
-- ============================================


-- 1. Total Jobs
SELECT COUNT(*) AS total_jobs
FROM jobs;


-- 2. Total Applications
SELECT COUNT(*) AS total_applications
FROM applications;


-- 3. Total Hired Applicants
SELECT COUNT(*) AS total_hired
FROM applications
WHERE status = 'Hired';


-- 4. Applications Per Month
SELECT
    DATE_TRUNC('month', applied_at) AS month,
    COUNT(*) AS total_applications
FROM applications
GROUP BY DATE_TRUNC('month', applied_at)
ORDER BY month;


-- 5. Jobs Posted Per Month
SELECT
    DATE_TRUNC('month', created_at) AS month,
    COUNT(*) AS jobs_posted
FROM jobs
GROUP BY DATE_TRUNC('month', created_at)
ORDER BY month;


-- 6. Jobs vs Applications Per Month
SELECT
    DATE_TRUNC('month', j.created_at) AS month,
    COUNT(DISTINCT j.job_id) AS jobs_posted,
    COUNT(DISTINCT a.application_id) AS applications
FROM jobs j
LEFT JOIN applications a
    ON a.job_id = j.job_id
GROUP BY DATE_TRUNC('month', j.created_at)
ORDER BY month;


-- 7. Applications Per Job
SELECT
    COUNT(a.application_id)::DECIMAL
    / NULLIF(COUNT(DISTINCT j.job_id), 0)
    AS applications_per_job
FROM jobs j
LEFT JOIN applications a
    ON a.job_id = j.job_id;


-- 8. Applications Per Year
SELECT
    EXTRACT(YEAR FROM applied_at) AS year,
    COUNT(*) AS total_applications
FROM applications
GROUP BY EXTRACT(YEAR FROM applied_at)
ORDER BY year;


-- 9. Jobs Per Year
SELECT
    EXTRACT(YEAR FROM created_at) AS year,
    COUNT(*) AS total_jobs
FROM jobs
GROUP BY EXTRACT(YEAR FROM created_at)
ORDER BY year;
