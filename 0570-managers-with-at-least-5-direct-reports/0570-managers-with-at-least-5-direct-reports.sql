# Write your MySQL query statement below
SELECT name FROM employee
WHERE id IN(
    SELECT managerID 
    FROM employee
    GROUP BY managerID
    HAVING COUNT(*)>=5
);