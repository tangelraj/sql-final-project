CREATE TABLE genres (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE movies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    release_year INT NOT NULL,
    genre_id INT NOT NULL,
    FOREIGN KEY (genre_id) REFERENCES genres(id)
);
CREATE TABLE ratings (
    user_id INT NOT NULL,
    movie_id INT NOT NULL,
    score DECIMAL(2,1) CHECK (score BETWEEN 0 AND 10),
    PRIMARY KEY (user_id, movie_id),
    FOREIGN KEY (movie_id) REFERENCES movies(id)
);
-- Genres
INSERT INTO genres (name) VALUES
('Action'), ('Drama'), ('Comedy');

-- Movies
INSERT INTO movies (title, release_year, genre_id) VALUES
('Inception', 2010, 1),
('The Godfather', 1972, 2),
('The Hangover', 2009, 3);

-- Ratings
INSERT INTO ratings (user_id, movie_id, score) VALUES
(1, 1, 9.0),
(2, 1, 8.5),
(1, 2, 9.5),
(3, 3, 7.0);
SELECT m.title, AVG(r.score) AS avg_rating
FROM movies m
LEFT JOIN ratings r ON m.id = r.movie_id
GROUP BY m.id, m.title
ORDER BY avg_rating DESC;
SELECT m.title, m.release_year, g.name AS genre
FROM movies m
JOIN genres g ON m.genre_id = g.id
ORDER BY m.release_year DESC;
SELECT m.title, AVG(r.score) AS avg_rating
FROM movies m
JOIN ratings r ON m.id = r.movie_id
GROUP BY m.id, m.title
ORDER BY avg_rating DESC
LIMIT 3;
SELECT m.title, g.name AS genre, AVG(r.score) AS avg_rating
FROM movies m
JOIN genres g ON m.genre_id = g.id
LEFT JOIN ratings r ON m.id = r.movie_id
WHERE g.name = 'Action'
GROUP BY m.id, m.title, g.name;
