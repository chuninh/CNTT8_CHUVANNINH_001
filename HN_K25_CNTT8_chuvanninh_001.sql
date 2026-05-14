CREATE DATABASE hackathon;
USE hackathon;

CREATE TABLE movies (
movie_id char(5) primary key ,
movie_name varchar(100) not null unique,
genre  varchar(100) not null,
duration int not null,
age_rating varchar(10)
);

CREATE TABLE rooms(
room_id char(5) primary key,
room_name varchar(10) not null unique,
seat_count int not null,
room_type enum("2D","3D","imax") ,
room_status bit(1) not null 
);

CREATE TABLE showtimes(
show_id char(5) primary key,
movie_id char(5),
foreign key (movie_id) references movies(movie_id),
room_id char(5),
foreign key (room_id) references rooms(room_id),
start_time datetime not null,
end_time datetime not null,
check (start_time<end_time),
show_status enum("scheduled","cancellled","suspended")
);

CREATE TABLE bookings(
booking_id char(5) primary key,
show_id char(5),
foreign key (show_id) references showtimes(show_id),
seat_no varchar(10) not null,
hold_time datetime not null,
payment_status enum ("paid","pending","expired")
);

insert into movies
values ('ph001','avengers: scret wasrs','action',180,'13'),
 ('ph002','doraemon movie','animation',105,'p'),
 ('ph003','the nun','horror',120,'18'),
 ('ph004','interstellar','sci-fi',169,'13'),
 ('ph005','kungfu panda 4','animation',94,'p');
 
 
 insert into rooms
 values ('pc001','hall a',120,'imax',1),
  ('pc002','hall b',80,'3D',1),
   ('pc003','hall c',60,'2D',0),
    ('pc004','hall d',100,'3D',1),
     ('pc005','hall e',150,'imax',1);
     
insert into showtimes
values  ('sc001','ph001','pc001','2026-5-20 18:00','2026-5-20 21:00','scheduled'),
  ('sc002','ph002','pc002','2026-5-20 14:00','2026-5-20 15:45','scheduled'),
   ('sc003','ph003','pc003','2026-5-20 20:00','2026-5-20 22:00','cancellled'),
    ('sc004','ph004','pc004','2026-5-21 19:00','2026-5-21 21:49','scheduled'),
     ('sc005','ph005','pc001','2026-5-21 09:00','2026-5-21 10:34','scheduled'),
      ('sc006','ph001','pc002','2026-5-21 14:00','2026-5-21 17:00','scheduled');

insert into bookings
values  ('bk001','sc001','a12','2026-5-20 17:45','paid'),
  ('bk002','sc001','a13','2026-5-20 17:46','pending'),
   ('bk003','sc001','a14','2026-5-20 17:40','expired'),
    ('bk004','sc001','b01','2026-5-20 17:42','expired'),
     ('bk005','sc001','b02','2026-5-20 17:43','expired'),
       ('bk006','sc002','b05','2026-5-20 13:55','paid'),
       ('bk007','sc004','c20','2026-5-21 18:50','paid'),
       ('bk008','sc005','d09','2026-5-21 08:55','pending'),
       ('bk009','sc006','e01','2026-5-21 13:30','paid'),
       ('bk010','sc006','e02','2026-5-21 13:35','paid');
       
update showtimes
set show_status ='suspended'
where movie_id = 'ph003';

delete from movies
where movie_name = 'the nun';

-- ko xoa dc tai vi phim dang co suat chieu 

-- cach xoa la se thay doi trang thai 

update showtimes
set show_status ='suspended'
where movie_id = 'ph003';


select r.room_name,s.start_time
from rooms r join showtimes s on  r.room_id =s.room_id
where movie_id = 'ph001';

select b.booking_id
from bookings b join showtimes s on b.show_id=s.show_id
group by b.booking_id,s.show_id,b.payment_status
having s.show_id ='sc001' and b.payment_status = 'pending';

select s.show_id,s.start_time,s.end_time
from showtimes s
limit 5 offset 3;

select s.show_id , r.seat_count, m.movie_name ,count(b.payment_status/r.seat_count *100) 
from showtimes s join rooms r on s.room_id=r.room_id
                     join movies m on m.movie_id = s.movie_id
                     join bookings b on s.show_id=b.show_id
where  b.payment_status='paid'
group by b.payment_status,r.seat_count,m.movie_name,s.show_id
having count(b.payment_status/r.seat_count *100);


select s.show_id
from showtimes s join bookings b on s.show_id=b.show_id
where  b.payment_status='expired'
group by b.payment_status,s.show_id
having count(b.payment_status);


