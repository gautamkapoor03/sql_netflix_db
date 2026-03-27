-- netflix
create table netflix(
show_id varchar(6),
type varchar(10),
title varchar(105),
director varchar(210),
casts varchar(1000),
country varchar(150),
date_added varchar(50),
release_year int,
rating varchar(10),
duration varchar(15),
listed_in varchar(100),
description varchar(260)
)
select * from netflix
-- 1. Count the Number of Movies vs TV Shows
select count(*) from netflix

select distinct type as types from netflix
-- 2. Find the Most Common Rating for Movies and TV Shows
SELECT 
TYPE, RATING
FROM(
select type ,
       rating,
       count(*),
	   RANK() OVER(PARTITION BY COUNT(*)) AS RANKING
from netflix
group by 1,2 
) AS TI
WHERE RANKING = 1
-- 3. List All Movies Released in a Specific Year (e.g., 2020)
SELECT * from netflix 
where release_year = 2020

-- 4. Find the Top 5 Countries with the Most Content on Netflix

SELECT * 
FROM
(
    SELECT 
        UNNEST(STRING_TO_ARRAY(country, ',')) AS country,
        COUNT(*) AS total_content
    FROM netflix
    GROUP BY 1
) AS t1
WHERE country IS NOT NULL
ORDER BY total_content DESC
LIMIT 5;
-- 5. Identify the Longest Movie
select * from netflix
where
type = 'Movie'
and 
duration =  (select max(duration) from netflix)


-- 6. Find Content Added in t
select * from netflixhe Last 5 Years

where to_date(date_added,'month,dd,yyyy')  >= current_date - interval '5 year'



-- 7. Find All Movies/TV Shows by Director 'Rajiv Chilaka'

SELECT *
FROM (
    SELECT 
        *,
        UNNEST(STRING_TO_ARRAY(director, ',')) AS director_name
    FROM netflix
) AS t
WHERE director_name = 'Rajiv Chilaka';
-- 8. List All TV Shows with More Than 5 Season
SELECT *
FROM netflix
WHERE type = 'TV Show'
  AND SPLIT_PART(duration, ' ', 1)::INT > 5;
-- 9. Count the Number of Content Items in Each Genre
SELECT 
    UNNEST(STRING_TO_ARRAY(listed_in, ',')) AS genre,
    COUNT(*) AS total_content
FROM netflix
GROUP BY 1;

-- 12. Find All Content Without a Director
SELECT * 
FROM netflix
WHERE director IS NULL;


-- END OF PROJECT

