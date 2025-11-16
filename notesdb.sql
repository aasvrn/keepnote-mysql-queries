CREATE DATABASE IF NOT EXISTS notesdb;
USE notesdb;

DROP TABLE IF EXISTS NoteReminder;
DROP TABLE IF EXISTS NoteCategory;
DROP TABLE IF EXISTS UserNote;
DROP TABLE IF EXISTS Reminder;
DROP TABLE IF EXISTS Category;
DROP TABLE IF EXISTS Note;
DROP TABLE IF EXISTS `User`;

CREATE TABLE `User` (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  user_name VARCHAR(100) NOT NULL,
  user_added_date DATE NOT NULL,
  user_password VARCHAR(255) NOT NULL,
  user_mobile VARCHAR(20)
);

CREATE TABLE `Note` (
  note_id INT AUTO_INCREMENT PRIMARY KEY,
  note_title VARCHAR(255) NOT NULL,
  note_content TEXT,
  note_status VARCHAR(30) NOT NULL,
  note_creation_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE `Category` (
  category_id INT AUTO_INCREMENT PRIMARY KEY,
  category_name VARCHAR(100) NOT NULL,
  category_descr TEXT,
  category_creation_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  category_creator VARCHAR(100) NOT NULL
);

CREATE TABLE `Reminder` (
  reminder_id INT AUTO_INCREMENT PRIMARY KEY,
  reminder_name VARCHAR(100) NOT NULL,
  reminder_descr TEXT,
  reminder_type VARCHAR(50) NOT NULL,
  reminder_creation_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  reminder_creator VARCHAR(100) NOT NULL
);

CREATE TABLE `UserNote` (
  usernote_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  note_id INT NOT NULL,
  UNIQUE KEY uniq_user_note (user_id, note_id),
  FOREIGN KEY (user_id) REFERENCES `User`(user_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (note_id) REFERENCES `Note`(note_id) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE `NoteCategory` (
  notecategory_id INT AUTO_INCREMENT PRIMARY KEY,
  note_id INT NOT NULL,
  category_id INT NOT NULL,
  UNIQUE KEY uniq_note_category (note_id, category_id),
  FOREIGN KEY (note_id) REFERENCES `Note`(note_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (category_id) REFERENCES `Category`(category_id) ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE `NoteReminder` (
  notereminder_id INT AUTO_INCREMENT PRIMARY KEY,
  note_id INT NOT NULL,
  reminder_id INT NOT NULL,
  UNIQUE KEY uniq_note_reminder (note_id, reminder_id),
  FOREIGN KEY (note_id) REFERENCES `Note`(note_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (reminder_id) REFERENCES `Reminder`(reminder_id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO `User` (user_name, user_added_date, user_password, user_mobile) VALUES
('Alice', '2024-10-12', 'alice@123', '1234567890'),
('Bob', '2024-11-01', 'bob@123', '2345678901'),
('Charlie', '2024-11-10', 'charlie@123', '3456789012');

INSERT INTO `Note` (note_title, note_content, note_status, note_creation_date) VALUES
('Project Plan', 'Draft plan for Q4 project', 'active', '2024-11-12 09:00:00'),
('Grocery List', 'Milk, Eggs, Bread', 'active', '2024-11-12 10:00:00'),
('Archive Example', 'Old note to archive', 'archived', '2024-10-01 08:30:00');

INSERT INTO `Category` (category_name, category_descr, category_creation_date, category_creator) VALUES
('Work', 'Work related notes', '2024-11-11 12:00:00', 'Alice'),
('Personal', 'Personal notes and lists', '2024-11-12 12:00:00', 'Bob'),
('Learning', 'Study and learning materials', '2024-11-13 12:00:00', 'Charlie');

INSERT INTO `Reminder` (reminder_name, reminder_descr, reminder_type, reminder_creation_date, reminder_creator) VALUES
('Email Client', 'Send weekly status update', 'one-time', '2024-11-12 13:00:00', 'Alice'),
('Team Meeting', 'Sprint planning meeting', 'recurring', '2024-11-13 09:00:00', 'Bob'),
('Backup Files', 'Monthly backup reminder', 'recurring', '2024-11-14 20:00:00', 'Charlie');

INSERT INTO `UserNote` (user_id, note_id) VALUES
(1, 1),
(1, 2),
(2, 3);

INSERT INTO `NoteCategory` (note_id, category_id) VALUES
(1, 1),
(2, 2),
(3, 1),
(1, 3);

INSERT INTO `NoteReminder` (note_id, reminder_id) VALUES
(1, 1),
(1, 2),
(2, 3);

SELECT * FROM `User` WHERE user_id = 1 AND user_password = 'alice@123';

SELECT * FROM `Note` WHERE note_creation_date = '2024-11-12 10:00:00';

SELECT * FROM `Category` WHERE category_creation_date > '2024-11-12 00:00:00';

SELECT note_id FROM `UserNote` WHERE user_id = 1;

UPDATE `Note`
SET note_title = 'Updated Project Plan',
    note_content = 'Finalized plan for Q4 project',
    note_status = 'active'
WHERE note_id = 1;

SELECT n.*
FROM `Note` n
JOIN `UserNote` un ON un.note_id = n.note_id
WHERE un.user_id = 1;

SELECT n.*
FROM `Note` n
JOIN `NoteCategory` nc ON nc.note_id = n.note_id
WHERE nc.category_id = 1;

SELECT r.*
FROM `Reminder` r
JOIN `NoteReminder` nr ON nr.reminder_id = r.reminder_id
WHERE nr.note_id = 1;

SELECT *
FROM `Reminder`
WHERE reminder_id = 2;

INSERT INTO `Note` (note_title, note_content, note_status, note_creation_date)
VALUES ('New user note', 'Created by user 1', 'active', NOW());

INSERT INTO `UserNote` (user_id, note_id)
VALUES (1, LAST_INSERT_ID());

INSERT INTO `Note` (note_title, note_content, note_status, note_creation_date)
VALUES ('User note to category', 'Created by user for category', 'active', NOW());

INSERT INTO `NoteCategory` (note_id, category_id)
VALUES (LAST_INSERT_ID(), 2);

INSERT INTO `Reminder` (reminder_name, reminder_descr, reminder_type, reminder_creation_date, reminder_creator)
VALUES ('Follow Up', 'Follow up on tasks', 'one-time', NOW(), 'Alice');

INSERT INTO `NoteReminder` (note_id, reminder_id)
VALUES (1, LAST_INSERT_ID());

DELETE FROM `UserNote` WHERE user_id = 1 AND note_id = 3;
DELETE FROM `Note` WHERE note_id = 3;

DELETE FROM `NoteCategory` WHERE note_id = 2 AND category_id = 1;

