-- 1. Show every game
SELECT title, release_year
FROM games;

-- 2. Sort games from newest to oldest
SELECT title, release_year
FROM games
ORDER BY release_year DESC;

-- 3. Find games released since 2020
SELECT title, release_year
FROM games
WHERE release_year >= 2020
ORDER BY release_year DESC;

-- 4. Search a game by part of its title
SELECT title, release_year
FROM games
WHERE title LIKE '%Grand Theft Auto%'
ORDER BY release_year ASC;

-- 5. Show game titles with genre names
SELECT games.title, genres.name AS genre
FROM games
JOIN genres ON games.genre_id = genres.id;

-- 6. Find games in the RPG genre
SELECT games.title, games.release_year,
       genres.name AS genre
FROM games
JOIN genres ON games.genre_id = genres.id
WHERE genres.name = 'RPG'
ORDER BY games.release_year DESC;

-- 7. Connect games, genres, and publishers
SELECT games.title, games.release_year,
       genres.name AS genre,
       publishers.name AS publisher
FROM games
JOIN genres ON games.genre_id = genres.id
JOIN publishers ON games.publisher_id = publishers.id
ORDER BY games.title ASC;

-- 8. Filter by publisher and year
SELECT games.title, games.release_year,
       publishers.name AS publisher
FROM games
JOIN publishers ON games.publisher_id = publishers.id
WHERE publishers.name = 'Rockstar Games'
AND games.release_year > 2010
ORDER BY games.release_year ASC;

-- 9. Count games in each genre
SELECT genres.name AS genre,
       COUNT(games.id) AS total_games
FROM games
JOIN genres ON games.genre_id = genres.id
GROUP BY genres.name
ORDER BY total_games DESC;

-- 10. Find publishers with at least three games
SELECT publishers.name AS publisher,
       COUNT(games.id) AS total_games,
       MAX(games.release_year) AS latest_release
FROM games
JOIN publishers ON games.publisher_id = publishers.id
GROUP BY publishers.name
HAVING COUNT(games.id) >= 3
ORDER BY total_games DESC, publisher ASC;