# Netflix Data Analysis (SQL Project)

## Project Overview

This project focuses on analyzing Netflix content data using SQL to extract meaningful insights about movies and TV shows.
The goal is to understand content distribution, trends, and patterns using real-world data.

---
<p align="center">
  <img src="logo.png" width="600">
</p>
## Objectives

* Analyze distribution of Movies vs TV Shows
* Identify popular ratings and content trends
* Explore country-wise and genre-wise content distribution
* Perform real-world SQL-based analysis
* Build a portfolio-ready project for data analyst roles

---

## Tools and Technologies

* SQL (PostgreSQL)
* GitHub (Version Control)
* Excel (Optional for validation)

---

## Project Structure

* netflix_sql_project.sql
* netflix_dataset.csv
* README.md

---

## Dataset Description

The dataset contains Netflix content information with the following columns:

* show_id – Unique content ID
* type – Movie or TV Show
* title – Name of the content
* director – Director name
* casts – Cast members
* country – Country of origin
* date_added – Date added to Netflix
* release_year – Year of release
* rating – Content rating
* duration – Duration (minutes or seasons)
* listed_in – Genre
* description – Content description

---

## Business Problems Solved

1. Count number of Movies vs TV Shows
2. Find most common rating for each type
3. List content released in a specific year
4. Identify top 5 countries with most content
5. Find the longest movie
6. Identify content added in last 5 years
7. Find content by a specific director
8. List TV shows with more than 5 seasons
9. Count content by genre
10. Identify content without a director

---

## SQL Queries and Solutions

### 1. Count Movies vs TV Shows

```sql id="9k8fhs"
SELECT type, COUNT(*) AS total
FROM netflix
GROUP BY type;
```

### 2. Most Common Rating per Type

```sql id="n1d8qa"
SELECT type, rating
FROM (
    SELECT type, rating, COUNT(*) AS cnt,
           RANK() OVER (PARTITION BY type ORDER BY COUNT(*) DESC) AS rank
    FROM netflix
    GROUP BY type, rating
) t
WHERE rank = 1;
```

### 3. Content Released in 2020

```sql id="p8z2wl"
SELECT *
FROM netflix
WHERE release_year = 2020;
```

### 4. Top 5 Countries with Most Content

```sql id="h4c2sk"
SELECT country, COUNT(*) AS total_content
FROM (
    SELECT UNNEST(STRING_TO_ARRAY(country, ',')) AS country
    FROM netflix
) t
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_content DESC
LIMIT 5;
```

### 5. Longest Movie

```sql id="j3k9as"
SELECT *
FROM netflix
WHERE type = 'Movie'
ORDER BY SPLIT_PART(duration, ' ', 1)::INT DESC
LIMIT 1;
```

### 6. Content Added in Last 5 Years

```sql id="m7w1ds"
SELECT *
FROM netflix
WHERE TO_DATE(date_added, 'Month DD, YYYY') >= CURRENT_DATE - INTERVAL '5 years';
```

### 7. Content by Director Rajiv Chilaka

```sql id="z9x1qn"
SELECT *
FROM (
    SELECT *, UNNEST(STRING_TO_ARRAY(director, ',')) AS director_name
    FROM netflix
) t
WHERE director_name = 'Rajiv Chilaka';
```

### 8. TV Shows with More Than 5 Seasons

```sql id="w8l3rp"
SELECT *
FROM netflix
WHERE type = 'TV Show'
AND SPLIT_PART(duration, ' ', 1)::INT > 5;
```

### 9. Content Count by Genre

```sql id="k2o9vd"
SELECT genre, COUNT(*) AS total_content
FROM (
    SELECT UNNEST(STRING_TO_ARRAY(listed_in, ',')) AS genre
    FROM netflix
) t
GROUP BY genre;
```

### 10. Content Without Director

```sql id="y7e4tz"
SELECT *
FROM netflix
WHERE director IS NULL;
```

---

## Key Insights

* Movies dominate the platform compared to TV Shows
* Certain ratings are significantly more common
* Content is heavily concentrated in a few countries
* Some genres are more popular than others
* Many entries have missing director information

---

## Business Recommendations

* Invest more in high-performing genres
* Expand content production in underrepresented regions
* Improve metadata quality (missing directors)
* Focus on content types with higher engagement

---

## Project Outcomes

* Strengthened SQL skills
* Improved data analysis thinking
* Built a strong portfolio project
* Gained practical understanding of real-world datasets

---

## Repository Link

Add your GitHub repository link here

---

## Author

Gautam Kapoor
Aspiring Data Analyst

---
