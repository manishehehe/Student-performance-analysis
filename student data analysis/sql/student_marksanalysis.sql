# creating a database named Students
create database Students;
use Students;

# first creating a table within students then using import data wiz we import data
# from the excel sheet
CREATE TABLE students (
    student_id VARCHAR(10),
    student_name VARCHAR(100),
    student_email VARCHAR(100),
    year VARCHAR(10),
    degree VARCHAR(20),
    second_language VARCHAR(20),
    additional_course VARCHAR(5),
    phone_number VARCHAR(15),
    city VARCHAR(50),
    club VARCHAR(50)
);

# filtering all the details from the table students where they took German 
SELECT * FROM students where second_language = 'German';

# filtering all the details from the table students where they took German
select student_name from students
where second_language = 'french' and additional_course = 'Yes';

select student_id, student_name from students
where degree in ('BSc','BCom','BTech');

select student_id, student_name from students
where student_name like 'S%' and degree in ('BArch','BTech');

select student_id, student_name, degree, city from students 
where degree in ('BCom','BSc','Psychology') and student_name like '%a%';

select student_id, student_name from students
order by student_name asc limit 5 ; 

select student_id, student_name, degree from students
order by degree desc ; 

select Student_id, student_name from students
where degree = 'BTech' order by student_name asc limit 3;

select student_name from students 
where additional_course = 'Yes' order by city asc limit 5 ;

select count(*) from students 
where additional_course = 'Yes';

select degree, count(*)
from students Group by degree ;

select degree, count(*)
from students group by degree order by count(*) desc;

select city, count(*)
from students where additional_course = 'Yes' group by city 
order by count(*) asc; 

select avg(marks)
from student_details;

select round(avg(marks),2)
from student_details;

select Academic_Background,round(avg(marks),2) as ag
from student_details 
group by Academic_Background 
order by ag asc; 

select Academic_Background, round(avg(marks),2) as ag
from student_details 
group by Academic_Background 
having avg(marks)> 65 
order by ag desc;

select distinct academic_background
from student_details;

select distinct city
from students;

select count(distinct city)
from students;

select count(distinct academic_background)
from student_details;

select city, degree, count(*) from students 
group by city, degree ;

select city, degree, count(*) from students 
group by city, degree 
having count(*) >= 3
order by count(*) desc ;

select s.student_id, s.student_name, d.marks, d.academic_background
from students s
inner join student_details d
on s.student_id = d.student_id;

select s.student_name, d.marks, d.academic_background
from students s 
inner join student_details d 
on s.student_id = d.student_id 
where d.marks > 80; 

select s.student_name, s.degree, d.marks 
from students s
join student_details d 
on s.student_id = d.student_id
order by d.marks desc; 

select s.degree, round(avg(d.marks),2) 
from students s
join student_details d
on s.student_id = d.student_id
group by s.degree
order by round(avg(d.marks),2) desc ; 

select s.student_id, s.student_name, d.marks
from students s  
left join student_details d 
on s.student_id = d.student_id;

select s.student_id, s.student_name, d.marks
from students s 
left join student_details d 
on s.student_id = d.student_id 
where d.marks is null;

select s.degree, round(avg(d.marks),2)
from students s
left join student_details d 
on s.student_id = d.student_id
group by s.degree
order by round(avg(d.marks),2) desc; 
 













