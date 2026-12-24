drop table student;
CREATE table student(id int, name varchar(50), email varchar(100),
PRIMARY KEY (id), Unique key (email));
INSERT into student values (1, 'ram', "abc@gmail"), (2, 'sri', "ac@gmail");
SELECT * from student;
ALTER TABLE student ADD COLUMN age int;
ALTER TABLE student ADD CONSTRAINT age CHECK (age between 18 and 60);
desc student;
INSERT INTO student value (3, 'raj', 'anemail',     18);
select * from student;
ALTER TABLE student ADD status varchar(10);
desc student;
ALTER TABLE student MODIFY status varchar(10) default 'active';
desc student;
insert into student(id, name, email, age) values (4, 'jar', 'mymail', 20);
SELECT * from student;

-- q5 rule: two couse cant have same start date
drop table enrollment; drop table course;
create table course(id int, name varchar(50), start DATE, 
PRIMARY KEY(name, start));

create table enrollment(id int, stu_id int, course_name varchar(50), start date,
foreign key forcourseref (course_name, start) references course(name, start));

ALTER TABLE enrollment 
add CONSTRAINT foreign key forcourseref (course_name, start) references course(name, start)
on DELETE RESTRICT;

ALTER TABLE enrollment ADD CONSTRAINT checking id CHECK (id > 0);
desc course;
desc enrollment;