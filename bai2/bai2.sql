USE cntt8_session6;
CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_name VARCHAR(150) NOT NULL,
    city VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    star_rating INT CHECK (star_rating BETWEEN 1 AND 5)
);
CREATE TABLE Rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_id INT NOT NULL,
    room_name VARCHAR(100) NOT NULL,
    price_per_night DECIMAL(15 , 2 ) NOT NULL CHECK (price_per_night > 0),
    capacity INT DEFAULT 1,
    room_status VARCHAR(20) DEFAULT 'AVAILABLE',
    FOREIGN KEY (hotel_id)
        REFERENCES Hotels (hotel_id)
);
INSERT INTO Hotels(hotel_name, city, address, star_rating)
VALUES
('Sunrise Hotel', 'Da Nang', '12 Tran Phu', 5),
('Ocean View Resort', 'Nha Trang', '99 Beach Road', 4),
('Royal Palace', 'Ha Noi', '45 Kim Ma', 5);
INSERT INTO Rooms(hotel_id, room_name, price_per_night, capacity)
VALUES
(1, 'Standard Room', 1200000, 2),
(1, 'Deluxe Room', 2000000, 3),
(1, 'VIP Suite', 5000000, 5),
(2, 'Sea View Room', 900000, 2),
(2, 'Family Room', 1800000, 4),
(3, 'Business Room', 1500000, 2),
(3, 'Presidential Suite', 7000000, 6);

/*
cố tình nhét cột room_name vào câu lệnh SELECT trên lại vi phạm quy tắc toán học của phép gom nhóm (GROUP BY) vì:
Khi dùng GROUP BY hotel_id, data sẽ gom nhiều dòng của cùng một khách sạn thành 1 nhóm, nên khi GROUP BY hotel_id, database phải trả về đúng 1 dòng cho hotel 1
Nhưng room_name ko có GROUP BY nên dât không biết chọn Deluxe Standard hay VIP Suite để đưa vào kết quả
*/
SELECT hotel_id, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;