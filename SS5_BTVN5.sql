CREATE TABLE Users(
user_id int primary key auto_increment,
user_name varchar(100) not null unique,
total_orders INT
);

SELECT 
    user_name AS Tên_Khách_Hàng,
    CASE 
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders >= 100 THEN 'Vàng'
        WHEN total_orders < 100 OR total_orders IS NULL THEN 'Bạc'
        ELSE 'Bạc' 
    END AS Xep_Hang
FROM Users;