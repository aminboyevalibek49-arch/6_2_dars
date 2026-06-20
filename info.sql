-- info.sql
-- PostgreSQL / psql uchun tayyor script
-- VS Code ichida ham shu faylni ochib ishlatishingiz mumkin

-- =========================================================
-- 0) CLEANUP (xohlasangiz qoldiring)
-- =========================================================
DROP TABLE IF EXISTS talaba_kurslar CASCADE;
DROP TABLE IF EXISTS oqituvchi_kurslar CASCADE;
DROP TABLE IF EXISTS talabalar CASCADE;
DROP TABLE IF EXISTS oqituvchilar CASCADE;
DROP TABLE IF EXISTS kurslar CASCADE;

-- =========================================================
-- 1) JADVALLAR
-- =========================================================

CREATE TABLE talabalar (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    age INT,
    city VARCHAR(50),
    grade NUMERIC(5,2)
);

CREATE TABLE oqituvchilar (
    teacher_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    salary NUMERIC(10,2)
);

CREATE TABLE kurslar (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    price NUMERIC(10,2)
);

-- Talaba <-> Kurs (many-to-many)
CREATE TABLE talaba_kurslar (
    id SERIAL PRIMARY KEY,
    student_id INT NOT NULL REFERENCES talabalar(student_id) ON DELETE CASCADE,
    course_id INT NOT NULL REFERENCES kurslar(course_id) ON DELETE CASCADE
);

-- O'qituvchi <-> Kurs (many-to-many)
CREATE TABLE oqituvchi_kurslar (
    id SERIAL PRIMARY KEY,
    teacher_id INT NOT NULL REFERENCES oqituvchilar(teacher_id) ON DELETE CASCADE,
    course_id INT NOT NULL REFERENCES kurslar(course_id) ON DELETE CASCADE
);

-- =========================================================
-- 2) TEST UCHUN MA'LUMOTLAR
-- =========================================================

INSERT INTO talabalar (full_name, birth_date, age, city, grade) VALUES
('Ali Valiyev',     '2004-03-15', 21, 'Toshkent', 88),
('Vali Karimov',    '2005-07-10', 20, 'Samarqand', 76),
('Shahzod Rahimov', '2003-12-01', 22, 'Xorazm', 91),
('Dilshod Aliyev',  '2006-01-20', 19, 'Buxoro', 67),
('Shaxnoza Ismoilova','2004-11-11',21, 'Toshkent', 95),
('Jasur Qodirov',   '2005-04-04', 20, 'Andijon', 82),
('Madina Sodiqova', '2003-09-09', 22, 'Samarqand', 89),
('Shahnoza Raximova','2006-06-06',19, 'Xorazm', 73),
('Kamron Shodiyev', '2004-08-08', 21, 'Navoiy', 84),
('Sardor Eshonov',  '2005-02-28', 20, 'Toshkent', 79),
('Sherzod Rustamov','2004-10-10', 21, 'Namangan', 86),
('Bekzod Shukurov', '2003-05-05', 22, 'Xorazm', 92),
('Aziza Shomurodova','2006-07-17',19, 'Samarqand', 81),
('Shahboz Yoqubov', '2005-09-23', 20, 'Toshkent', 90),
('Umid Olimov',     '2004-01-30', 21, 'Fargona', 71);

INSERT INTO oqituvchilar (full_name, city, salary) VALUES
('Rustam Xasanov', 'Toshkent', 7000000),
('Rano Karimova',  'Samarqand', 6500000),
('Dilbar Jo''rayeva', 'Xorazm', 7200000),
('Ravshan Tursunov', 'Buxoro', 6800000),
('Aziz Qosimov', 'Toshkent', 7500000),
('Ra''no Sobirova', 'Xorazm', 7100000),
('Botir Rasulov', 'Namangan', 6400000),
('Ruxshona Alimova', 'Samarqand', 6900000),
('Shuhrat Yuldashev', 'Navoiy', 6700000),
('Rahima Ortiqova', 'Andijon', 7300000),
('Rasul Hamidov', 'Toshkent', 7050000),
('Risolat Nematova', 'Fargona', 7150000),
('Ravza Otaboyeva', 'Xorazm', 7000000),
('Javlon Mamatov', 'Buxoro', 6600000),
('Rauf Ergashev', 'Samarqand', 7400000),
('Nigora Tohirova', 'Toshkent', 7200000),
('Raufjon Eshonqulov', 'Xorazm', 7600000),
('Iroda Murodova', 'Andijon', 6500000),
('Ra''no Tursunova', 'Samarqand', 6800000),
('Rixsivoy Rajabov', 'Toshkent', 7700000),
('Zafar Abdullayev', 'Nukus', 6900000),
('Rashid Qodirov', 'Xorazm', 7350000),
('Ra''noxon Aliyeva', 'Buxoro', 6950000),
('Rostam Nurmatov', 'Namangan', 6850000),
('Ruxsora Ahmedova', 'Toshkent', 7100000),
('Risolat Karimova', 'Samarqand', 7000000);

INSERT INTO kurslar (course_name, price) VALUES
('PostgreSQL', 500000),
('Node.js', 700000),
('Python', 650000),
('Java', 800000),
('Frontend', 600000);

INSERT INTO talaba_kurslar (student_id, course_id) VALUES
(1,1),(1,2),
(2,1),
(3,2),(3,3),
(4,4),
(5,1),(5,3),
(6,2),
(7,3),
(8,1),
(9,5),
(10,2),
(11,1),(11,5),
(12,3),
(13,4),
(14,2),(14,5),
(15,1);

INSERT INTO oqituvchi_kurslar (teacher_id, course_id) VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,1),
(7,2),
(8,3),
(9,4),
(10,5);

-- =========================================================
-- 3) 1-VAZIFA: TALABALAR + KURSLAR
-- =========================================================

-- 1. INDEX
CREATE INDEX idx_talabalar_student_id ON talabalar(student_id);

-- 2. ORDER BY
-- Baholar bo'yicha katta -> kichik
SELECT * FROM talabalar
ORDER BY grade DESC;

-- Baholar bo'yicha kichik -> katta
SELECT * FROM talabalar
ORDER BY grade ASC;

-- 3. OFFSET va LIMIT
-- 5-o'rindagi talabadan boshlab keyingi 10 ta talaba
SELECT * FROM talabalar
ORDER BY student_id
OFFSET 4
LIMIT 10;

-- 4. GROUP BY
-- Shahar bo'yicha guruhlash va o'quvchilar soni
SELECT city, COUNT(*) AS talabalar_soni
FROM talabalar
GROUP BY city
ORDER BY talabalar_soni DESC, city;

-- 5. AS
SELECT
    student_id,
    full_name,
    birth_date AS "tug'ilgan_sana"
FROM talabalar;

-- 6. UNION
-- Masalan: PostgreSQL va Node.js kursidagi talabalarni birlashtirish
SELECT t.student_id, t.full_name
FROM talabalar t
JOIN talaba_kurslar tk ON t.student_id = tk.student_id
JOIN kurslar k ON tk.course_id = k.course_id
WHERE k.course_name = 'PostgreSQL'

UNION

SELECT t.student_id, t.full_name
FROM talabalar t
JOIN talaba_kurslar tk ON t.student_id = tk.student_id
JOIN kurslar k ON tk.course_id = k.course_id
WHERE k.course_name = 'Node.js';

-- 7. HAVING
-- Har bir kurs bo'yicha o'rtacha bahosi 80 dan yuqori bo'lgan kurslar
SELECT
    k.course_id,
    k.course_name,
    ROUND(AVG(t.grade), 2) AS ortacha_baho
FROM kurslar k
JOIN talaba_kurslar tk ON k.course_id = tk.course_id
JOIN talabalar t ON tk.student_id = t.student_id
GROUP BY k.course_id, k.course_name
HAVING AVG(t.grade) > 80
ORDER BY ortacha_baho DESC;

-- 9. BETWEEN, OR, AND
-- Bahosi 70 va 90 orasida bo'lgan YOKI (Toshkentda yashaydigan VA bahosi 75 dan yuqori bo'lgan) talabalar
SELECT *
FROM talabalar
WHERE (grade BETWEEN 70 AND 90)
   OR (city = 'Toshkent' AND grade > 75);

-- 10. LIKE va ILIKE
-- Ismi "sh" bilan boshlanadigan yoki tugaydigan talabalar (case-insensitive)
SELECT *
FROM talabalar
WHERE full_name ILIKE 'sh%'
   OR full_name ILIKE '%sh';

-- =========================================================
-- 4) 2-VAZIFA: EXTENDED STUDENT-TEACHER MANAGEMENT
-- =========================================================

-- 1. INDEX
CREATE INDEX idx_oqituvchilar_teacher_id ON oqituvchilar(teacher_id);

-- 2. ORDER BY va LIMIT
-- Har bir kurs bo'yicha 10 ta eng yaxshi talaba
SELECT
    k.course_name,
    top_t.full_name,
    top_t.grade
FROM kurslar k
CROSS JOIN LATERAL (
    SELECT t.full_name, t.grade
    FROM talaba_kurslar tk
    JOIN talabalar t ON tk.student_id = t.student_id
    WHERE tk.course_id = k.course_id
    ORDER BY t.grade DESC
    LIMIT 10
) top_t
ORDER BY k.course_name, top_t.grade DESC;

-- 3. GROUP BY va HAVING
-- Har bir o'qituvchi bo'yicha o'rtacha bahosi 85 dan yuqori bo'lgan kurslar
SELECT
    o.teacher_id,
    o.full_name AS oqituvchi,
    k.course_name,
    ROUND(AVG(t.grade), 2) AS ortacha_baho
FROM oqituvchilar o
JOIN oqituvchi_kurslar ok ON o.teacher_id = ok.teacher_id
JOIN kurslar k ON ok.course_id = k.course_id
JOIN talaba_kurslar tk ON k.course_id = tk.course_id
JOIN talabalar t ON tk.student_id = t.student_id
GROUP BY o.teacher_id, o.full_name, k.course_name
HAVING AVG(t.grade) > 85
ORDER BY o.full_name, ortacha_baho DESC;

-- 4. UNION va AS
-- Talabalar va o'qituvchilarni shahar bo'yicha birlashtirish
SELECT
    full_name,
    city,
    'talaba' AS shaxs_turi
FROM talabalar

UNION

SELECT
    full_name,
    city,
    'oqituvchi' AS shaxs_turi
FROM oqituvchilar
ORDER BY city, full_name;

-- 5. BETWEEN, OR, AND
-- Yoshi 18 va 25 orasida bo'lgan yoki Samarqand / Xorazmda yashaydigan talabalar
SELECT *
FROM talabalar
WHERE age BETWEEN 18 AND 25
   OR city IN ('Samarqand', 'Xorazm');

-- 6. LIKE va ILIKE
-- Talabalar ismi "o" harfi bilan tugaydiganlar
SELECT *
FROM talabalar
WHERE full_name ILIKE '%o';

-- O'qituvchilar ismi R harfi bilan boshlanadiganlar (case-insensitive)
SELECT *
FROM oqituvchilar
WHERE full_name ILIKE 'r%';

-- 7. OFFSET va LIMIT
-- 20-o'rindagi o'qituvchidan boshlab keyingi 5 ta o'qituvchi
SELECT *
FROM oqituvchilar
ORDER BY teacher_id
OFFSET 19
LIMIT 5;
