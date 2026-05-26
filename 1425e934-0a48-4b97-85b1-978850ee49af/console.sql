CREATE SCHEMA qlsinhvien;
CREATE TABLE qlsinhvien.students(
    student_id SERIAL PRIMARY KEY ,
    student_name VARCHAR(50) NOT NULL ,
    student_age INT,
    student_major VARCHAR(50),
    student_gpa DECIMAL(3,2)
);
INSERT INTO qlsinhvien.students(student_id, student_name, student_age, student_major, student_gpa)
VALUES ('1','An','20','CNTT','3.5'),
       ('2','Bình','21','Toán','3.2'),
       ('3','Cường','22','CNTT','3.8'),
       ('4','Dương','20','Vật Lý','3.0'),
       ('5','Em','21','CNTT','2.9');
-- Thêm sinh viên mới: "Hùng", 23 tuổi, chuyên ngành "Hóa học", GPA 3.4
INSERT INTO qlsinhvien.students(student_id, student_name, student_age, student_major, student_gpa)
VALUES ('6','Hùng','23','Hóa Học','3.4');
-- Cập nhật GPA của sinh viên "Bình" thành 3.6
UPDATE qlsinhvien.students
SET student_gpa ='3.6'
WHERE student_name = 'Bình';
-- Xóa sinh viên có GPA thấp hơn 3.0
DELETE FROM qlsinhvien.students
WHERE student_gpa <'3.0';
-- Liệt kê tất cả sinh viên, chỉ hiển thị tên và chuyên ngành, sắp xếp theo GPA giảm dần
SELECT qlsinhvien.students.student_name,
       qlsinhvien.students.student_major,
       qlsinhvien.students.student_gpa
FROM qlsinhvien.students
ORDER BY student_gpa DESC;
-- Liệt kê tên sinh viên đầu tiên tìm thấy có chuyên ngành "CNTT"
SELECT qlsinhvien.students.student_name
FROM qlsinhvien.students
WHERE qlsinhvien.students.student_major ='CNTT'
LIMIT 1;
-- Liệt kê sinh viên có GPA từ 3.0 đến 3.6
SELECT *
FROM qlsinhvien.students
WHERE qlsinhvien.students.student_gpa BETWEEN 3.0 AND 3.6;
-- Liệt kê sinh viên có tên bắt đầu bằng chữ 'C' (sử dụng LIKE/ILIKE)
SELECT *
FROM qlsinhvien.students
WHERE qlsinhvien.students.student_name LIKE 'C%';
--Hiển thị 3 sinh viên đầu tiên theo thứ tự tên tăng dần, hoặc lấy từ sinh viên thứ 2 đến thứ 4 bằng LIMIT và OFFSET
 SELECT *
 FROM qlsinhvien.students
 ORDER BY qlsinhvien.students.student_id ASC
 LIMIT 3;
SELECT *
FROM qlsinhvien.students
ORDER BY qlsinhvien.students.student_id
LIMIT 3 OFFSET 2;