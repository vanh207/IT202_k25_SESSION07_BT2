USE `session07`;
SET SQL_SAFE_UPDATES = 0;
CREATE TABLE `Students`(
	`Student_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Student_Name` VARCHAR(150) NOT NULL
);

CREATE TABLE `Payments`(
	`Payment_Id` INT PRIMARY KEY AUTO_INCREMENT,
	`Student_Id` INT ,
    `Amount` BIGINT
);

INSERT INTO `Students` (`Student_Name`)
VALUES
('Nguyễn Văn A'),
('Trần Thị B'),
('Lê Văn C'),
('Phạm Thị D'),
('DEMON :Đ');

INSERT INTO `Payments` (`Student_Id`, `Amount`)
VALUES
(1, 50000000),
(1, 30000000),
(2, 200000000),
(3, 700000),
(3, 10000000),
(4, 400000000),
(5, 90000000);

DELETE FROM `payments`;
-- QUERY SAI 

SELECT  S.`Student_Name`, SUM(`Total_Spent`) AS `TỔNG`
FROM (
	SELECT `Student_Id`, SUM(`Amount`) AS `Total_Spent`
    FROM `payments`
    GROUP BY `Student_Id`
    HAVING SUM(`Amount`) > 10000000
) AS `DEMON`
INNER JOIN `students` S ON S. `Student_Id` = DEMON. `Student_Id`
GROUP BY S.`Student_Name`;

-- LÝ DO ĐƠN GIẢN LÀ VÌ KHÔNG CÓ BÍ DANH ĐẶT CHO BẢNG NÊN NÓ BỊ LỖI 
-- SỬA: ĐẶT BÍ DANH CHO BẢNG