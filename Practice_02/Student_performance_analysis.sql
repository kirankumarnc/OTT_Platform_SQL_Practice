-- data creation
CREATE TABLE StudentMarks (
    StudentID INT,
    StudentName VARCHAR(50),
    Subject VARCHAR(50),
    Marks INT
);

INSERT INTO StudentMarks (StudentID, StudentName, Subject, Marks) VALUES
(1, 'Amit', 'Maths', 85),
(1, 'Amit', 'Science', 92),
(1, 'Amit', 'English', 76),
(1, 'Amit', 'Economics', 89),

(2, 'Priya', 'Maths', 95),
(2, 'Priya', 'Science', 88),
(2, 'Priya', 'English', 90),
(2, 'Priya', 'Economics', 70),

(3, 'Rahul', 'Maths', 65),
(3, 'Rahul', 'Science', 72),
(3, 'Rahul', 'English', 80),
(3, 'Rahul', 'Economics', 60);
/*
1. Student performance analysis
A company is analyzing the academic performance of students as part of an education sector project.
	They maintain a table StudentMarks that stores student names, their subjects, and marks obtained.
	The management wants to identify the best-performing areas of each student.
	Write a SQL query to find the total marks of the Top 2 subjects for each student based on their marks.
*/
WITH ranked_subjects AS (
	SELECT
		StudentID,
        StudentName,
        Subject,
        Marks,
        ROW_NUMBER() OVER(PARTITION BY StudentName ORDER BY Marks DESC) AS rn
	FROM studentmarks
)
SELECT
	StudentID,
	StudentName,
    SUM(Marks) AS top2_marks
FROM ranked_subjects
WHERE rn <= 2
GROUP BY StudentID,StudentName;



