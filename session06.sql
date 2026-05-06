USE telephone_directory_db;

CREATE TABLE contact_details (
	id INT PRIMARY KEY AUTO_INCREMENT,
    time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    duration INT NOT NULL,
    contact_id INT NOT NULL,
    FOREIGN KEY (contact_id) REFERENCES contacts(id) ON DELETE CASCADE
);

CREATE TABLE blacklist_contacts (
	id INT PRIMARY KEY AUTO_INCREMENT,
    contact_id INT NOT NULL,
    blocked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO contact_details (duration, contact_id) 
VALUES
	(30, 2),
    (90, 5),
    (3600, 10),
    (1, 25),
    (45, 8);
    
INSERT INTO blacklist_contacts (contact_id) VALUES 
(20),
(40),
(32);
    
SELECT * FROM contacts;

SELECT * FROM contact_details;

SELECT * FROM blacklist_contacts;

-- Lấy ra thông tin chi tiết cuộc gọi
SELECT c.id, c.name, c.phone_number, cd.duration FROM contacts c 
JOIN contact_details cd
ON c.id = cd.contact_id;

-- Lấy ra thông tin chi tiết bị block
SELECT c.id, c.phone_number, c.name FROM contacts c
JOIN blacklist_contacts bc
ON c.id = bc.contact_id;

-- Về nhà: Tìm hiểu phương pháp cốt lõi để JOIN, phân biệt với liên kết khoá ngoại

-- Đếm các liên hệ hiện có
SELECT COUNT(id) total_contact FROM contacts;

-- Tìm liên hệ có số lần gọi nhiều nhất
SELECT MAX(contact_count) max_call FROM contacts;

-- Tìm liên hệ có số lần gọi ít nhất
SELECT MIN(contact_count) min_call FROM contacts;

-- Tính trung bình số cuộc gọi
SELECT AVG(contact_count) avg_call FROM contacts;

SELECT 
	COUNT(id) total_contact, 
    MAX(contact_count) max_call, 
    MIN(contact_count) min_call, 
    AVG(contact_count) avg_call
FROM contacts;

-- Gom nhóm theo thành phố
SELECT city, COUNT(id) city_count FROM contacts GROUP BY city HAVING COUNT(id) < 10;

SELECT * FROM contacts HAVING contact_count > 5;
