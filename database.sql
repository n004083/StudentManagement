CREATE DATABASE IF NOT EXISTS student_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE student_db;

CREATE TABLE IF NOT EXISTS user (
    user_id VARCHAR(20) PRIMARY KEY,
    password VARCHAR(50) NOT NULL,
    user_type INT NOT NULL,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS major (
    major_id VARCHAR(20) PRIMARY KEY,
    major_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS classes (
    class_id VARCHAR(20) PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL,
    major_id VARCHAR(20),
    FOREIGN KEY (major_id) REFERENCES major(major_id)
);

CREATE TABLE IF NOT EXISTS student (
    student_id VARCHAR(20) PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    gender VARCHAR(10),
    birthday DATE,
    class_id VARCHAR(20),
    FOREIGN KEY (class_id) REFERENCES classes(class_id)
);

CREATE TABLE IF NOT EXISTS teacher (
    teacher_id VARCHAR(20) PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    gender VARCHAR(10),
    title VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS subject (
    subject_id VARCHAR(20) PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credit INT NOT NULL,
    hours INT NOT NULL
);

CREATE TABLE IF NOT EXISTS teaching (
    teaching_id INT AUTO_INCREMENT PRIMARY KEY,
    teacher_id VARCHAR(20),
    subject_id VARCHAR(20),
    class_id VARCHAR(20),
    semester VARCHAR(50),
    FOREIGN KEY (teacher_id) REFERENCES teacher(teacher_id),
    FOREIGN KEY (subject_id) REFERENCES subject(subject_id),
    FOREIGN KEY (class_id) REFERENCES classes(class_id)
);

CREATE TABLE IF NOT EXISTS score (
    score_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(20),
    subject_id VARCHAR(20),
    score DOUBLE,
    semester VARCHAR(50),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (subject_id) REFERENCES subject(subject_id)
);

INSERT INTO user VALUES ('admin', 'admin', 1, '管理员');
INSERT INTO user VALUES ('edu001', 'edu001', 4, '教务员张老师');
INSERT INTO user VALUES ('t001', 't001', 2, '李教授');
INSERT INTO user VALUES ('t002', 't002', 2, '王老师');
INSERT INTO user VALUES ('s001', 's001', 3, '学生A');
INSERT INTO user VALUES ('s002', 's002', 3, '学生B');

INSERT INTO major VALUES ('M001', '计算机科学与技术');
INSERT INTO major VALUES ('M002', '软件工程');
INSERT INTO major VALUES ('M003', '信息管理与信息系统');

INSERT INTO classes VALUES ('C001', '计科2021级1班', 'M001');
INSERT INTO classes VALUES ('C002', '计科2021级2班', 'M001');
INSERT INTO classes VALUES ('C003', '软工2021级1班', 'M002');

INSERT INTO student VALUES ('s001', '张三', '男', '2002-05-10', 'C001');
INSERT INTO student VALUES ('s002', '李四', '女', '2002-08-15', 'C001');
INSERT INTO student VALUES ('s003', '王五', '男', '2002-03-20', 'C002');
INSERT INTO student VALUES ('s004', '赵六', '女', '2002-11-25', 'C002');

INSERT INTO teacher VALUES ('t001', '李教授', '男', '教授');
INSERT INTO teacher VALUES ('t002', '王老师', '女', '讲师');
INSERT INTO teacher VALUES ('t003', '张老师', '男', '副教授');

INSERT INTO subject VALUES ('S001', '高等数学', 4, 64);
INSERT INTO subject VALUES ('S002', '数据结构', 4, 64);
INSERT INTO subject VALUES ('S003', '操作系统', 3, 48);
INSERT INTO subject VALUES ('S004', '计算机网络', 3, 48);
INSERT INTO subject VALUES ('S005', '数据库原理', 3, 48);

INSERT INTO teaching (teacher_id, subject_id, class_id, semester) VALUES ('t001', 'S001', 'C001', '2023-2024第一学期');
INSERT INTO teaching (teacher_id, subject_id, class_id, semester) VALUES ('t001', 'S001', 'C002', '2023-2024第一学期');
INSERT INTO teaching (teacher_id, subject_id, class_id, semester) VALUES ('t002', 'S002', 'C001', '2023-2024第一学期');
INSERT INTO teaching (teacher_id, subject_id, class_id, semester) VALUES ('t003', 'S003', 'C002', '2023-2024第一学期');

INSERT INTO score (student_id, subject_id, score, semester) VALUES ('s001', 'S001', 95, '2023-2024第一学期');
INSERT INTO score (student_id, subject_id, score, semester) VALUES ('s001', 'S002', 88, '2023-2024第一学期');
INSERT INTO score (student_id, subject_id, score, semester) VALUES ('s002', 'S001', 82, '2023-2024第一学期');
INSERT INTO score (student_id, subject_id, score, semester) VALUES ('s002', 'S002', 90, '2023-2024第一学期');