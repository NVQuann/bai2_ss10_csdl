CREATE DATABASE `session10`;
USE `session10`;

CREATE TABLE `Patients`(
	`Patient_ID` INT PRIMARY KEY,
    `Phone` VARCHAR(15) UNIQUE,
    `Age` INT NOT NULL,
    `Address` VARCHAR(255) NOT NULL
);
-- Chèn 500.000 dữ liệu giả lập

DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
	DECLARE i INT DEFAULT 1;
    
    WHILE i <= 500000 DO
        INSERT INTO Patients (Patient_ID, Phone, Age, Address)
        VALUES (
            i,
            CONCAT('090', LPAD(i,7,'0')),
            FLOOR(RAND()*100),
            'Ho Chi Minh City'
        );
        SET i = i + 1;
	END WHILE;
END //
DELIMITER ;

CALL SeedPatients();



EXPLAIN ANALYZE
SELECT *
FROM `patients` WHERE `Phone` = '0900000123';

-- '-> Rows fetched before execution  (cost=0..0 rows=1) 
-- (actual time=600e-6..700e-6 rows=1 loops=1)\n'

--  SAU KHI SỬ  DỤNG INDEX

CREATE INDEX `Index_Phone_Patient` ON `patients`(`Phone`);

-- '-> Rows fetched before execution  
-- (cost=0..0 rows=1) (actual time=400e-6..600e-6 rows=1 loops=1)\n'

-- SELECT nhanh hơn cực mạnh
-- từ O(n) -> O(log n)