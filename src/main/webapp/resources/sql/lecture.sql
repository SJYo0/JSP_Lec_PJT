use LectureDB;

create table lecture(
	l_id varchar(30) not null, /*강의코드*/
	l_name varchar(30),	/*강의명*/
	l_prof varchar(30),	/*교수명*/
	l_time varchar(30),	/*강의시간*/
	l_description text,	/*설명*/
	l_major varchar(30),	/*개설학과*/
	l_score integer, /*학점*/
	l_grade integer, /*학년*/
	l_classification varchar(20),	/*이수구분*/
	l_room varchar(40),	/*강의실*/
	l_capacity integer, /*수강정원*/
	l_book varchar(30),	/*사용교재*/
	l_fileName varchar(20),	/*교재이미지*/
	/*------------평가방법--------------*/
	l_midExam integer, /*중간고사*/
	l_finalExam integer, /*기말고사*/
	l_task integer,	/*과제*/
	l_attendance integer, /*출석*/
	l_etc integer,	/*기타*/
	primary key(l_id)
)default charset=utf8;

select * from lecture;

ALTER TABLE lecture
 COLUMN l_price;
 
 alter table lecture
add l_count int default 0;