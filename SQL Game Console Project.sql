use `sql project`;

SELECT * FROM ConsoleGames cg
JOIN ConsoleDates cd ON cg.Platform = cd.Platform;


SELECT 
ROUND(
SUM(cg.NA_Sales) /
SUM(cg.NA_Sales + cg.EU_Sales + cg.JP_Sales + cg.Other_Sales)
* 100, 2
) AS NA_Percentage
FROM ConsoleGames cg
JOIN ConsoleDates cd
ON cg.Platform = cd.Platform;


SELECT cg.Name, cg.Platform, cg.Year FROM ConsoleGames cg
JOIN ConsoleDates cd ON cg.Platform = cd.Platform
ORDER BY cg.Platform ASC, cg.Year DESC;


SELECT cg.Name, LEFT(cg.Publisher, 4) AS Publisher_Short FROM ConsoleGames cg
JOIN ConsoleDates cd ON cg.Platform = cd.Platform;

select * from ConsoleGames;

select * from Consoledates;



SELECT cg.Platform, cd.FirstRetailAvailability FROM ConsoleGames cg
JOIN ConsoleDates cd ON cg.Platform = cd.Platform
WHERE MONTH(cd.FirstRetailAvailability) IN (11, 12);


SELECT cg.Platform, MAX(cg.Year) - MIN(cg.Year) AS Lifespan FROM ConsoleGames cg
JOIN ConsoleDates cd ON cg.Platform = cd.Platform
GROUP BY cg.Platform ORDER BY Lifespan ASC;

DESCRIBE ConsoleGames;

SELECT Name, CAST(Year AS SIGNED) AS ReleaseYear
FROM ConsoleGames;