-- Lesson 1, Task 1: Find the title of each film
SELECT title
FROM movies;

-- Lesson 1, Task 2: Find the director of each film
SELECT director
FROM movies;

-- Lesson 1, Task 3: Find the title and director of each film
SELECT title, director
FROM movies;

-- Lesson 1, Task 4: Find the title and year of each film
SELECT title, year
FROM movies;

-- Lesson 1, Task 5: Find all the information about each film
SELECT *
FROM movies;

-- Lesson 2, Task 1: Find the movie with a row id of 6
SELECT *
FROM movies
WHERE id = 6;

-- Lesson 2, Task 2: Find the movies released in the years between 2000 and 2010
SELECT *
FROM movies
WHERE year BETWEEN 2000 AND 2010;

-- Lesson 2, Task 3: Find the movies NOT released in the years between 2000 and 2010
SELECT *
FROM movies
WHERE year NOT BETWEEN 2000 AND 2010;

-- Lesson 2, Task 4: Find the first 5 Pixar movies and their release year
SELECT title, year
FROM movies
ORDER BY id
LIMIT 5;

-- Lesson 3 Task 1: Find all the Toy Story movies
SELECT *
FROM movies
WHERE title LIKE 'Toy Story%';

-- Lesson 3 Task 2: Find all the movies directed by John Lasseter
SELECT *
FROM movies
WHERE director = 'John Lasseter';

-- Lesson 3 Task 3: Find all the movies (and director) not directed by John Lasseter
SELECT title, director
FROM movies
WHERE director <> 'John Lasseter';

-- Lesson 3 Task 4: Find all the WALL-* movies
SELECT title, director
FROM movies
WHERE title LIKE 'WALL-%';

-- Lesson 4 Task 1: List all directors of Pixar movies (alphabetically), without duplicates
SELECT DISTINCT director
FROM movies
ORDER BY director;

-- Lesson 4 Task 2: List the last four Pixar movies released (most recent to least)
SELECT title, year
FROM movies
ORDER BY year DESC
LIMIT 4;

-- Lesson 4 Task 3: List the first five Pixar movies sorted alphabetically
SELECT title, year
FROM movies
ORDER BY title
LIMIT 5;

-- Lesson 4 Task 4: List the next five Pixar movies sorted alphabetically
SELECT title, year
FROM movies
ORDER BY title
LIMIT 5 OFFSET 5;

-- Lesson 5 Task 1: List all the Canadian cities and their populations
SELECT city, population
FROM north_american_cities
WHERE country = 'Canada';

-- Lesson 5 Task 2: Order all the cities in the United States by their latitude from north to south
SELECT city, latitude
FROM north_american_cities
WHERE country = 'United States'
ORDER BY latitude DESC;

-- Lesson 5 Task 3: List all the cities west of Chicago, ordered from west to east
SELECT city, longitude
FROM north_american_cities
WHERE longitude < -87.629798
ORDER BY longitude;

-- Lesson 5 Task 4: List the two largest cities in Mexico (by population)
SELECT city, population
FROM north_american_cities
WHERE country = 'Mexico'
ORDER BY population DESC
LIMIT 2;

-- Lesson 5 Task 5: List the third and fourth largest cities (by population) in the United States
SELECT city, population
FROM north_american_cities
WHERE country = 'United States'
ORDER BY population DESC
LIMIT 2 OFFSET 2;

-- Lesson 6 Task 1: Find the domestic and international sales for each movie
SELECT movies.title,
       boxoffice.domestic_sales,
       boxoffice.international_sales
FROM movies
JOIN boxoffice
  ON movies.id = boxoffice.movie_id;

-- Lesson 6 Task 2: Show the sales numbers for each movie that did better internationally than domestically
SELECT movies.title,
       boxoffice.domestic_sales,
       boxoffice.international_sales
FROM movies
JOIN boxoffice
  ON movies.id = boxoffice.movie_id
WHERE boxoffice.international_sales > boxoffice.domestic_sales;

-- Lesson 6 Task 3: List all the movies by their ratings in descending order
SELECT movies.title,
       boxoffice.rating
FROM movies
JOIN boxoffice
  ON movies.id = boxoffice.movie_id
ORDER BY boxoffice.rating DESC;

-- Lesson 7 Task 1: Find the list of all buildings that have employees
SELECT DISTINCT building
FROM employees;

-- Lesson 7 Task 2: Find the list of all buildings and their capacity
SELECT building_name, capacity
FROM buildings;

-- Lesson 7 Task 3: List all buildings and the distinct employee roles in each building (including empty buildings)
SELECT b.building_name, e.role
FROM buildings b
LEFT JOIN employees e
  ON e.building = b.building_name
GROUP BY b.building_name, e.role;

-- Lesson 8 Task 1: Find the name and role of all employees who have not been assigned to a building
SELECT name, role
FROM employees
WHERE building IS NULL;

-- Lesson 8 Task 2: Find the names of the buildings that hold no employees
SELECT b.building_name
FROM buildings b
LEFT JOIN employees e
  ON e.building = b.building_name
WHERE e.name IS NULL;

-- Lesson 9 Task 1: List all movies and their combined sales in millions of dollars
SELECT m.title,
       (b.domestic_sales + b.international_sales) / 1000000.0 AS combined_sales_millions
FROM movies m
JOIN boxoffice b
  ON b.movie_id = m.id;

-- Lesson 9 Task 2: List all movies and their ratings in percent
SELECT m.title,
       b.rating * 10 AS rating_percent
FROM movies m
JOIN boxoffice b
  ON b.movie_id = m.id;

-- Lesson 9 Task 3: List all movies that were released on even number years
SELECT title, year
FROM movies
WHERE year % 2 = 0;

-- Lesson 10 Task 1: Find the longest time that an employee has been at the studio
SELECT MAX(years_employed) AS longest_years
FROM employees;

-- Lesson 10 Task 2: For each role, find the average number of years employed by employees in that role
SELECT role, AVG(years_employed) AS avg_years
FROM employees
GROUP BY role;

-- Lesson 10 Task 3: Find the total number of employee years worked in each building
SELECT building, SUM(years_employed) AS total_years
FROM employees
GROUP BY building;

-- Lesson 11 Task 1: Find the number of Artists in the studio (without a HAVING clause)
SELECT COUNT(*) AS artist_count
FROM employees
WHERE role = 'Artist';

-- Lesson 11 Task 2: Find the number of Employees of each role in the studio
SELECT role, COUNT(*) AS num_employees
FROM employees
GROUP BY role;

-- Lesson 11 Task 3: Find the total number of years employed by all Engineers
SELECT SUM(years_employed) AS engineer_years
FROM employees
WHERE role = 'Engineer';

-- Lesson 12 Task 1: Find the number of movies each director has directed
SELECT director, COUNT(*) AS movie_count
FROM movies
GROUP BY director;

-- Lesson 12 Task 2: Find the total domestic and international sales that can be attributed to each director
SELECT m.director,
       SUM(b.domestic_sales + b.international_sales) AS total_sales
FROM movies m
JOIN boxoffice b
  ON b.movie_id = m.id
GROUP BY m.director
ORDER BY m.director;
