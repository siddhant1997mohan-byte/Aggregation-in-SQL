## Use “WORLD” Database to solve the following questions 
## (Hint : World Database is inbuilt in SQL Workbench so use code “use world;” to make use of the database)

select * from city;
select * from country;
select * from country language;
create database World;
use world;

## Question 1 : Count how many cities are there in each country?

SELECT 
    country_Name AS Country,
    COUNT(city.ID) AS Total_Cities
FROM city
INNER JOIN country
ON city.CountryCode = country_Code
GROUP BY country_Name;



## Question 2 : Display all continents having more than 30 countries.

SELECT 
    Continent,
    COUNT(Country_code) AS Total_Countries
FROM country
GROUP BY Continent
HAVING COUNT(Country_code) > 30;



##  Question 3 : List regions whose total population exceeds 200 million.

SELECT 
    c.Region,
    SUM(Country_Pop) AS Total_Population
FROM country c
GROUP BY c.Region
HAVING SUM(Country_Pop) > 200000000;



##  Question 4 : Find the top 5 continents by average GNP per country.

SELECT 
    Continent,
    AVG(GNP) AS Avg_GNP
FROM country
GROUP BY Continent
ORDER BY Avg_GNP DESC
LIMIT 5;



## Question 5 : Find the total number of official languages spoken in each continent.

SELECT 
    c.Continent,
    COUNT(DISTINCT cl.Language) AS Total_Official_Languages
FROM country c
JOIN countrylanguage cl
    ON c.Country_code = cl.CountryCode
WHERE cl.IsOfficial = 'Y'
GROUP BY c.Continent
ORDER BY c.Continent;


## Question 6 : Find the maximum and minimum GNP for each continent.
select
    c.Continent,
    MAX(c.GNP) AS Max_GNP,
    MIN(c.GNP) AS Min_GNP
FROM country AS c
GROUP BY c.Continent;



## Question 7 : Find the country with the highest average city population.

SELECT 
    Country_Name AS Country,
    AVG(City_Pop) AS Avg_City_Population
FROM city ct
JOIN country c
ON ct.CountryCode = Country_code
GROUP BY Country_Name
ORDER BY Avg_City_Population DESC
LIMIT 1;


## Question 8 : List continents where the average city population is greater than 200,000.

SELECT
    c.Continent,
    AVG(City_Pop) AS Avg_City_Population
FROM city ct
JOIN country c
ON ct.CountryCode = Country_code
GROUP BY c.Continent
HAVING AVG(City_Pop) > 200000;


## Question 9 : Find the total population and average life expectancy for each continent, ordered by average life
## expectancy descending.

SELECT
    c.continent,
    SUM(Country_Pop) AS Total_Population,
    AVG(c.lifeexpectancy) AS Avg_LifeExpectancy
FROM country AS c
GROUP BY c.continent
ORDER BY Avg_LifeExpectancy DESC;



##  Question 10 : Find the top 3 continents with the highest average life expectancy, but only include those where
## the total population is over 200 million.

SELECT
    c.Continent,
    SUM(Country_Pop) AS Total_Population,
    AVG(c.lifeexpectancy) AS Avg_LifeExpectancy
FROM country AS c
GROUP BY c.Continent
HAVING SUM(Country_Pop) > 200000000
ORDER BY Avg_LifeExpectancy DESC
LIMIT 3;