create database library;
use library;
create table BOOK(
b_id char(5) primary key,
b_name varchar(36) not null,
b_quanity int,
check(b_quanity>=0),
rent_price decimal(10,2) default (5000)
);

alter table BOOK
add column NgayNhap date not null;

create table BORROW_BOOKS(
	br_id int primary key auto_increment,
    id_b char(5),
    foreign key(id_b) references BOOK(b_id),
    r_day date not null default (current_date())
);


