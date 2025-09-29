create table SHIPPING (
	id varchar(10) not null,
	l_id varchar(30) not null,
	primary key(id, l_id),
	foreign key(id) references MEMBER(id),
	foreign key(l_id) references lecture(l_id)
) default charset=utf8;

select * from SHIPPING;

drop table SHIPPING;