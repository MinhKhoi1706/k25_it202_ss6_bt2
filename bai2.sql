SELECT hotel_id, room_name, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;	-- Trong mỗi nhóm có nhiều room_name khác nhau nên không xác định được room_name nào tương ứng với MIN(price). Vì room_name không nằm trong GROUP BY và không phải hàm tổng hợp nên vi phạm quy tắc GROUP BY gây lỗi ONLY_FULL_GROUP_BY.

SELECT hotel_id, MIN(price_per_night) 
FROM Rooms
GROUP BY hotel_id;