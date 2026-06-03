
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS notification;
DROP TABLE IF EXISTS disbursement;
DROP TABLE IF EXISTS document;
DROP TABLE IF EXISTS application;
DROP TABLE IF EXISTS eligibility_criteria;
DROP TABLE IF EXISTS scholarship;
DROP TABLE IF EXISTS provider;
DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS admin;



CREATE TABLE student (
    student_id        INT PRIMARY KEY,
    full_name         VARCHAR(100),
    email             VARCHAR(100),
    password          VARCHAR(100),
    date_of_birth     DATE,
    gender            VARCHAR(10),
    phone_number      VARCHAR(20),
    address           VARCHAR(200),
    gpa               FLOAT,
    field_of_study    VARCHAR(100),
    income_level      NUMERIC(10,2),
    enrollment_status VARCHAR(50)
);

CREATE TABLE provider (
    provider_id   INT PRIMARY KEY,
    org_name      VARCHAR(100),
    email         VARCHAR(100),
    phone         VARCHAR(20),
    website       VARCHAR(100),
    is_verified   BOOLEAN,
    registered_on DATE
);

CREATE TABLE scholarship (
    scholarship_id   INT PRIMARY KEY,
    provider_id      INT,
    title            VARCHAR(100),
    description      TEXT,
    amount           NUMERIC(10,2),
    available_seats  INT,
    deadline         DATE,
    scholarship_type VARCHAR(50),
    status           VARCHAR(20),
    posted_date      DATE,
    FOREIGN KEY (provider_id) REFERENCES provider(provider_id)
);

CREATE TABLE eligibility_criteria (
    criteria_id    INT PRIMARY KEY,
    scholarship_id INT,
    min_gpa        FLOAT,
    max_income     NUMERIC(10,2),
    required_field VARCHAR(100),
    nationality    VARCHAR(50),
    min_age        INT,
    max_age        INT,
    FOREIGN KEY (scholarship_id) REFERENCES scholarship(scholarship_id)
);

CREATE TABLE application (
    app_id         INT PRIMARY KEY,
    student_id     INT,
    scholarship_id INT,
    status         VARCHAR(20),
    submitted_at   TIMESTAMP,
    remarks        VARCHAR(200),
    reviewed_at    TIMESTAMP,
    FOREIGN KEY (student_id)     REFERENCES student(student_id),
    FOREIGN KEY (scholarship_id) REFERENCES scholarship(scholarship_id)
);

CREATE TABLE document (
    doc_id      INT PRIMARY KEY,
    app_id      INT,
    doc_type    VARCHAR(50),
    file_path   VARCHAR(200),
    uploaded_at TIMESTAMP,
    FOREIGN KEY (app_id) REFERENCES application(app_id)
);

CREATE TABLE disbursement (
    disbursement_id   INT PRIMARY KEY,
    app_id            INT,
    amount            NUMERIC(10,2),
    disbursement_date DATE,
    payment_method    VARCHAR(50),
    status            VARCHAR(20),
    FOREIGN KEY (app_id) REFERENCES application(app_id)
);

CREATE TABLE admin (
    admin_id  INT PRIMARY KEY,
    full_name VARCHAR(100),
    email     VARCHAR(100),
    password  VARCHAR(100),
    role      VARCHAR(50)
);

CREATE TABLE notification (
    notif_id   INT PRIMARY KEY,
    user_id    INT,
    message    VARCHAR(200),
    is_read    BOOLEAN,
    created_at TIMESTAMP
);

CREATE TABLE audit_log (
    log_id       INT PRIMARY KEY,
    performed_by INT,
    action       VARCHAR(100),
    table_name   VARCHAR(50),
    timestamp    TIMESTAMP,
    FOREIGN KEY (performed_by) REFERENCES admin(admin_id)
);



INSERT INTO student VALUES
(1, 'Maryam Naseem', 'maryam@gmail.com', 'pass123', '2002-03-15', 'Female', '0300-1111111', 'Lahore',    3.8, 'Computer Science', 45000.00, 'enrolled'),
(2, 'Zainab Liaqat', 'zainab@gmail.com', 'pass123', '2001-07-20', 'Female', '0300-2222222', 'Karachi',   3.5, 'Business',         60000.00, 'enrolled'),
(3, 'Ayesha Khan',   'ayesha@gmail.com', 'pass123', '2003-01-10', 'Female', '0300-3333333', 'Islamabad', 2.9, 'Medical',          80000.00, 'enrolled'),
(4, 'Nawaal Ahmed',  'nawaal@gmail.com', 'pass123', '2000-11-05', 'Female', '0300-4444444', 'Lahore',    3.2, 'Engineering',      55000.00, 'enrolled');

INSERT INTO provider VALUES
(1, 'HEC Pakistan',                'hec@hec.gov.pk',     '051-111000',    'www.hec.gov.pk',  TRUE,  '2024-01-01'),
(2, 'Punjab Education Foundation', 'info@pef.edu.pk',    '042-111000',    'www.pef.edu.pk',  TRUE,  '2024-02-15'),
(3, 'LUMS Endowment',              'aid@lums.edu.pk',    '042-3560-0000', 'www.lums.edu.pk', FALSE, '2024-03-10');

INSERT INTO scholarship VALUES
(1, 1, 'HEC Need-Based',    'For deserving students', 50000.00,  100, '2025-06-30', 'need-based',  'active', '2024-11-01'),
(2, 2, 'PEF Merit',         'For top scorers',        30000.00,   50, '2025-05-15', 'merit-based', 'active', '2024-11-10'),
(3, 3, 'LUMS Financial Aid','Partial tuition waiver', 120000.00,  20, '2025-04-30', 'merit-based', 'closed', '2024-10-01');

INSERT INTO eligibility_criteria VALUES
(1, 1, 2.5, 50000.00, 'Any',              'Pakistani', 18, 30),
(2, 2, 3.5, 70000.00, 'Any',              'Pakistani', 17, 28),
(3, 3, 3.7, 40000.00, 'Computer Science', 'Pakistani', 18, 25);

INSERT INTO application VALUES
(1, 1, 1, 'approved', '2025-01-10 09:00:00', 'Strong profile', '2025-01-20 11:00:00'),
(2, 2, 2, 'pending',  '2025-01-12 10:30:00', NULL,             NULL),
(3, 3, 1, 'rejected', '2025-01-08 08:00:00', 'GPA too low',    '2025-01-15 14:00:00'),
(4, 1, 3, 'pending',  '2025-01-14 12:00:00', NULL,             NULL);

INSERT INTO document VALUES
(1, 1, 'transcript',   '/docs/maryam_transcript.pdf', '2025-01-10 09:05:00'),
(2, 1, 'income_proof', '/docs/maryam_income.pdf',     '2025-01-10 09:06:00'),
(3, 2, 'transcript',   '/docs/zainab_transcript.pdf', '2025-01-12 10:35:00');

INSERT INTO disbursement VALUES
(1, 1, 50000.00, '2025-02-01', 'bank_transfer', 'completed');

INSERT INTO admin VALUES
(1, 'Sara Admin', 'sara@portal.com', 'adminpass', 'super_admin');

INSERT INTO notification VALUES
(1, 1, 'Your application has been approved!', FALSE, '2025-01-20 11:05:00'),
(2, 2, 'Your application is under review.',   FALSE, '2025-01-13 08:00:00'),
(3, 3, 'Your application was rejected.',      FALSE, '2025-01-15 14:05:00');

INSERT INTO audit_log VALUES
(1, 1, 'reviewed application', 'application', '2025-01-20 11:00:00'),
(2, 1, 'disbursed funds',      'disbursement', '2025-02-01 10:00:00');


-- JOINS

-- INNER JOIN
SELECT s.student_id, s.full_name, sc.title AS scholarship_name, a.status AS application_status
FROM application a
INNER JOIN student     s  ON a.student_id     = s.student_id
INNER JOIN scholarship sc ON a.scholarship_id = sc.scholarship_id;

-- LEFT JOIN
SELECT s.student_id, s.full_name, a.app_id, a.status AS application_status
FROM student s
LEFT JOIN application a ON s.student_id = a.student_id;

-- RIGHT JOIN
SELECT sc.scholarship_id, sc.title, a.app_id, a.status AS application_status
FROM application a
RIGHT JOIN scholarship sc ON a.scholarship_id = sc.scholarship_id;

-- FULL OUTER JOIN
SELECT s.full_name, sc.title AS scholarship
FROM student s
LEFT JOIN application  a  ON s.student_id     = a.student_id
LEFT JOIN scholarship  sc ON a.scholarship_id = sc.scholarship_id
UNION
SELECT s.full_name, sc.title AS scholarship
FROM student s
RIGHT JOIN application  a  ON s.student_id     = a.student_id
RIGHT JOIN scholarship  sc ON a.scholarship_id = sc.scholarship_id;

-- SELF JOIN
SELECT a.full_name AS student1, b.full_name AS student2, a.address AS shared_city
FROM student a
JOIN student b ON a.address = b.address AND a.student_id < b.student_id;

-- EQUI JOIN
SELECT sc.title, p.org_name, sc.amount, sc.deadline
FROM scholarship sc
INNER JOIN provider p ON sc.provider_id = p.provider_id;

-- NON-EQUI JOIN
SELECT s.full_name, s.gpa, s.income_level, sc.title AS eligible_scholarship
FROM student s
JOIN eligibility_criteria ec ON  s.gpa          >= ec.min_gpa
                              AND s.income_level <= ec.max_income
JOIN scholarship sc           ON  ec.scholarship_id = sc.scholarship_id
WHERE sc.status = 'active';