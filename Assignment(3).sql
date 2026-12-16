use student_grade;
------------------------------------------------------------
select count(recordid) total_student  from student;
select avg(grade) as average_student from student;
select max(grade) as max_grade from student;
select min(grade) as min_grade from student;
select count(distinct studentid) as distinct_student from student;
select courseid, avg(grade) as avg_grade_course from student
group by courseid;
select department,count(distinct studentid) as num_student_depatment from student
group by department;
select courseid, max(grade) as max_grade_course from student
group by courseid;
select department, min(grade) as min_grade_department from student
group by department;
select studentid, count(distinct courseid) as num_course_student from student 
group by studentid;
-----------------------------------------------------------------------
select courseid, avg(grade) as avg_grade_greater_than_75 from student
group by courseid
having avg(grade)>75;
select studentid, count(distinct courseid) as num_course_student from student 
group by studentid
having count(distinct courseid)>3;
select department, avg(grade) as avg_grade_less_than_65 from student
group by department
having avg(grade)<65;
select studentid, max(grade) as max_grade_100 from student
group by studentid
having max(grade)=100;
select courseid, count(distinct studentid) as courses_at_least_20_students from student
group by courseid 
having count(distinct studentid)>=20;
-----------------------------------------------------------------------
select studentid,count(distinct courseid) as num_courses, avg(grade) as avg_grade from student 
group by studentid
having count(distinct courseid) >=4 
and avg(grade) >80;

select department, max(grade) as max_grade, avg(grade) as avg_grade from student
group by department 
having max(grade)>= 2*avg(grade);

select courseid, avg(grade) as avg_grade from student
group by courseid
having avg(grade) > (select avg(grade) from student);

select studentid, min(grade) as lowest_grade from student
group by studentid
having min(grade) > 70;








