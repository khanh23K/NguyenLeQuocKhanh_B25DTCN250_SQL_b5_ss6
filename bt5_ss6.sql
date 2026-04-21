use ss6;
CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    room_id INT
);
SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;
-- boi neu dung not in ma gia tri co null thi gia tri tra ve se thanh unknow boi null=unknow
-- khac phuc bay null bang left join