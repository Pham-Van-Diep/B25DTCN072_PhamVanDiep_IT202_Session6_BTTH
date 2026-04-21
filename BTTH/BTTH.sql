CREATE database btth;
use btth;

create table Users(
	user_id int primary key,
    user_name varchar(50)
);

create table Hotels (
	hotel_id int primary key,
    rating tinyint
);

create table Bookings(
	booking_id int primary key,
    status varchar(10),
    total_price double,
    user_id int,
    hotel_id int,
    foreign key (user_id) references Users(user_id),
    foreign key (hotel_id) references Hotels(hotel_id)
);

-- USERS
INSERT INTO Users (user_id, user_name) VALUES
(1, 'An'),
(2, 'Binh'),
(3, 'Chi'),
(4, 'Dung'),
(5, 'Huy');

-- HOTELS
INSERT INTO Hotels (hotel_id, rating) VALUES
(101, 3),
(102, 4),
(103, 5),
(104, 4),
(105, 3);

-- BOOKINGS
INSERT INTO Bookings (booking_id, status, total_price, user_id, hotel_id) VALUES
(1001, 'COMPLETED', 25000000, 1, 101),
(1002, 'CANCELLED', 30000000, 1, 102),
(1003, 'COMPLETED', 45000000, 2, 103),
(1004, 'PENDING',   15000000, 3, 101),
(1005, 'COMPLETED', 50000000, 3, 104),
(1006, 'COMPLETED', 20000000, 4, 105),
(1007, 'CANCELLED', 35000000, 5, 103),
(1008, 'COMPLETED', 40000000, 2, 102),
(1009, 'PENDING',   18000000, 4, 104),
(1010, 'COMPLETED', 60000000, 5, 103);

select u.user_name as NAME, h.rating as RANKING, sum(b.total_price) as MONEY
from Bookings b
join Users u on b.user_id = u.user_id 
join Hotels h on b.hotel_id = h.hotel_id
where 
	b.status = 'COMPLETED'
    and b.total_price > 0
group by u.user_id, u.user_name, h.rating
having sum(b.total_price) >= 50000000
order by h.rating desc, MONEY desc;
