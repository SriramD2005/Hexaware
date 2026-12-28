DROP TABLE MyStudent;
CREATE TABLE MyStudent (    StudentID INT PRIMARY KEY,    StudentName VARCHAR(100),    English INT ,    Hindi INT, 
    Kannada  INT,    Science INT,    Social_Science INT,    maths INT,    TotlaScore INT, percentage int);

insert into MyStudent values(1,'Rahul',85,85,85,85,85,85,510,85);

select * from MyStudent;
GO
CREATE OR ALTER TRIGGER calculate_score
ON MyStudent
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE S
    SET
        S.TotlaScore = I.English + I.Hindi
                     + I.Kannada + I.Science
                     + I.Social_Science + I.maths,

        S.percentage = (
            I.English + I.Hindi
            + I.Kannada + I.Science
            + I.Social_Science + I.maths
        ) / 6
    FROM MyStudent S
    INNER JOIN inserted I
        ON S.StudentID = I.StudentID;
END;
GO
insert into MyStudent VALUES(2, 'ram', 95, 90, 85, 80, 95,85, 0, 0);
SELECT * from MyStudent;
GO