-- Active: 1778988614642@@127.0.0.1@3306@Practise2
create database Practise2;

use practise2

CREATE TABLE Students (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    contact_number INT,
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

INSERT INTO `Students` (
    customer_id,
    customer_name,
    contact_number,
    city,
    postal_code
)
VALUES
    (1, 'John Smith', 987654321, 'New York', '10001'),
    (2, 'Emma Johnson', 876543210, 'Chicago', '60601'),
    (3, 'Michael Brown', 765432109, 'Los Angeles', '90001'),
    (4, 'Sophia Davis', 654321098, 'Houston', '77001'),
    (5, 'William Wilson', 543210987, 'Phoenix', '85001');

CREATE PROCEDURE GetStudentByCity(
    IN p_city VARCHAR(100)
)
BEGIN
    SELECT *
    FROM `Students`
    WHERE city = p_city;
END 


CALL `GetStudentByCity`('Chicago');


