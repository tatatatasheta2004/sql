use student;
select * from student_grades;
select count(*) as total_records from student_grades;
select avg(grade) as average_grades from student_grades;
select max(grade) as max_grade from student_grades;
select min(grade) as min_grade from student_grades;
select count(distinct StudentId) as students from student_grades;
select (CourseID) , avg(grade) as average_grades from student_grades group by CourseID;
select (Department) , count(distinct StudentID) as total_students from student_grades group by Department;
select (CourseID) ,max(grade) as max_grades from student_grades group by CourseID;
select (Department) ,min(grade) as min_grades from student_grades group by Department;
select (StudentID) , count(distinct CourseID ) as courses_taken from student_grades group by StudentID;
select(CourseID), avg(Grade) as average_scores from student_grades group by CourseID having avg(Grade)>75;
select (StudentID),count(distinct CourseID) as courses_taken from student_grades group by StudentID having count(distinct CourseID)>3;
select (Department) , avg(Grade) as average_grade from student_grades group by Department having avg(Grade)<65;
select(StudentID),max(Grade) as max_grades from student_grades group by StudentID having max(Grade)=100;
select(CourseID), count(distinct StudentID)as students_enroll from student_grades group by CourseID having count(distinct StudentId)>20;
select(StudentID),count(distinct CourseID)as courses_enrolled,avg(Grade) as average_grade from student_grades group by StudentID having count(distinct CourseId)>=4 and avg(grade)>80
select(Department),max(Grade) as max_grade,avg(Grade) as average_grade from student_grades group by Department having  max(Grade)=2*avg(grade);
select(CourseID),avg(Grade) as average_grade from student_grades group by CourseID having avg(Grade)---cant query the overall part---
select(StudentId),min(Grade)as lowest_grade from student_grades group by StudentID having min(Grade)>70;
select(StudentId),min(Grade)as lowest_grade from student_grades group by StudentID having min(Grade)>70;
