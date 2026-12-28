-- CareerHub: sample data (run once after 01)
USE CareerHub;
GO
SET XACT_ABORT ON;

IF NOT EXISTS (SELECT 1 FROM Companies)
BEGIN
    BEGIN TRANSACTION;

    INSERT INTO Companies (CompanyName, Location) VALUES
    ('BlueLeaf Tech', 'Chennai'),
    ('Nimbus Works', 'Pune'),
    ('Coral Systems', 'Chennai'),
    ('Maple Labs', 'Hyderabad');

    INSERT INTO Jobs (CompanyID, JobTitle, JobDescription, JobLocation, Salary, JobType, PostedDate) VALUES
    (1, 'Java Developer',  'Build backend services', 'Chennai',   70000, 'Full-time', '2026-10-02'),
    (1, 'QA Analyst',      'Test web applications',  'Chennai',   55000, 'Full-time', '2026-10-05'),
    (2, 'Data Engineer',   'Manage data pipelines',  'Pune',      90000, 'Contract',  '2026-10-12'),
    (3, 'Web Developer',   'Create user interfaces', 'Chennai',   65000, 'Part-time', '2026-11-01'),
    (3, 'Support Intern',  'Unpaid internship',      'Chennai',       0, 'Part-time', '2026-11-03'),
    (2, 'DevOps Engineer', 'Handle deployments',     'Pune',      80000, 'Full-time', '2026-11-20');

    INSERT INTO Applicants (FirstName, LastName, Email, Phone, Resume, ExperienceYears, City, State) VALUES
    ('Nila',   'Ravi',  'nila@example.com',   '9000000001', 'nila.pdf',   4, 'Chennai', 'Tamil Nadu'),
    ('Vikram', 'Das',   'vikram@example.com', '9000000002', 'vikram.pdf', 2, 'Pune',    'Maharashtra'),
    ('Asha',   'Menon', 'asha@example.com',   '9000000003', 'asha.pdf',   5, 'Kochi',   'Kerala'),
    ('Farhan', 'Ali',   'farhan@example.com', '9000000004', 'farhan.pdf', 1, 'Chennai', 'Tamil Nadu');

    INSERT INTO Applications (JobID, ApplicantID, ApplicationDate, CoverLetter) VALUES
    (1, 1, '2026-10-06', 'Interested in Java work'),
    (1, 2, '2026-10-07', 'Keen to learn'),
    (3, 3, '2026-10-15', 'Experienced in data'),
    (4, 1, '2026-11-04', 'Enjoy front-end work');

    COMMIT;
END
GO