-- 1_Filter_Over_10000_Stars
SELECT name, owner, stars, language FROM Repositories WHERE stars > 10000 ORDER BY stars DESC;

-- 2_Search_Machine
SELECT name, owner, stars FROM Repositories WHERE name LIKE '%Machine%' ORDER BY stars DESC;

-- 3_AND
SELECT name, stars, forks FROM Repositories WHERE stars > 10000 AND forks > 5000 ORDER BY stars DESC;

-- 4_OR
SELECT name, stars, language FROM Repositories WHERE language = 'Python' OR language = 'C++' ORDER BY stars DESC LIMIT 15;

-- 5_NOT
SELECT name, stars, language FROM Repositories WHERE NOT language = 'Unknown' ORDER BY stars DESC LIMIT 15;

-- 6_Top10
SELECT name, owner, stars, language FROM Repositories ORDER BY stars DESC LIMIT 10;

-- 7_Count
SELECT COUNT(*) AS total_repositories FROM Repositories;

-- 8_Average
SELECT ROUND(AVG(stars), 2) AS average_stars FROM Repositories;

-- 9_Group_Having
SELECT language, COUNT(*) AS repository_count FROM Repositories GROUP BY language HAVING COUNT(*) > 5 ORDER BY repository_count DESC;