create database if not exists edu_platform;
use edu_platform;

create table students (
    student_id int primary key auto_increment,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    created_at date not null
);

create table payments (
    payment_id int primary key auto_increment,
    student_id int not null,
    amount decimal(10,2) not null,
    paid_at date not null,
    foreign key (student_id) references students(student_id)
);

insert into students (full_name, email, created_at) values
('nguyen van an',   'an@email.com',      '2023-03-10'),
('tran thi bich',   'bich@email.com',    '2023-05-22'),
('le van cuong',    'cuong@email.com',   '2023-07-15'),
('pham thi dung',   'dung@email.com',    '2023-09-01'),
('hoang van em',    'em@email.com',      '2024-01-05'),
('vo thi phuong',   'phuong@email.com',  '2024-02-18'),
('dang van hung',   'hung@email.com',    '2024-06-30');

insert into payments (student_id, amount, paid_at) values
(1, 1500000, '2024-03-10'),   
(2, 2200000, '2023-11-05'),   
(3, 3100000, '2024-07-22'),
(1, 980000,  '2024-09-15');   

-- cách 1 dùng not in 
select s.student_id ma_hoc_vien,
       s.full_name ho_ten,
       s.email
from   students s
where student_id not in (
    select student_id from payments
    where year(paid_at) = 2024
);
-- nhược điểm là nó sẽ kéo toàn bộ bản ghi thuôcj 2024 vào và k dừng lại sớm đc 
-- nếu trong subquery trả về chỉ 1 giá trị null thì toàn bộ not in sẽ trả về null

-- cách 2 dùng not exists
 select s.student_id ma_hoc_vien,
       s.full_name ho_ten,
       s.email
from   students s
where student_id not in (
    select 1
    from payments p
    where p.student_id = s.student_id -- dùng để tham chiếu tơis bảng bên ngoài  
    and year(paid_at) = 2024
)
-- nhược điểm viết dài hơn một chút
-- ưu điêmr là nó tham chiếu tới bảng ngoài để đưa ra kết luận cuối cùng 
-- và nó có thể dừng ở bất kỳ dữ liệu nào nếu trả về null
-- nó hoạt động linh hoạt hơn khi trả về 1 dữ liệu sẽ được quét qua rất nhanh chóng

