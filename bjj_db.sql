START TRANSACTION;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS classes;
DROP TABLE IF EXISTS members;

CREATE TABLE members (
  id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name  VARCHAR(50) NOT NULL
);

CREATE TABLE classes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  class_name VARCHAR(100) NOT NULL,
  weekday    VARCHAR(10)  NOT NULL,  
  start_time TIME NOT NULL
);

CREATE TABLE enrollments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  member_id INT NOT NULL,
  class_id  INT NOT NULL,
  enrolled_on DATE DEFAULT (CURRENT_DATE),
  FOREIGN KEY (member_id) REFERENCES members(id),
  FOREIGN KEY (class_id)  REFERENCES classes(id)
);

INSERT INTO members (first_name, last_name) VALUES
('Carmen','Rhodes'),
('John','Doe'),
('Rodrigo','Vaghi');

INSERT INTO classes (class_name, weekday, start_time) VALUES
('Gi Fundamentals','Tue','18:00:00'),
('No-Gi Conditioning','Thu','18:30:00'),
('Advanced Sparring','Sat','10:00:00');

INSERT INTO enrollments (member_id, class_id) VALUES
(1,1), 
(1,2), 
(2,3);

COMMIT;
