CREATE DATABASE b2_ss6;
USE b2_ss6;

-- Khi bạn dùng GROUP BY hotel_id, hệ thống sẽ gộp tất cả các dòng có cùng hotel_id thành 1 dòng duy nhất. Một khách sạn lại có nhiều tên phòng (room_name) khác nhau. Nếu bạn cố đưa room_name vào SELECT, cơ sở dữ liệu sẽ không biết phải bốc ngẫu nhiên tên phòng nào ra để hiển thị, vi phạm quy tắc toán học của phép gom nhóm.

-- Cach sua
SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;