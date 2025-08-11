CREATE TABLE teams (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE matches (
    id INT PRIMARY KEY AUTO_INCREMENT,
    team1_id INT NOT NULL,
    team2_id INT NOT NULL,
    match_date DATE NOT NULL,
    FOREIGN KEY (team1_id) REFERENCES teams(id),
    FOREIGN KEY (team2_id) REFERENCES teams(id)
);
CREATE TABLE scores (
    match_id INT NOT NULL,
    team_id INT NOT NULL,
    score INT NOT NULL,
    PRIMARY KEY (match_id, team_id),
    FOREIGN KEY (match_id) REFERENCES matches(id),
    FOREIGN KEY (team_id) REFERENCES teams(id)
);
-- Teams
INSERT INTO teams (name) VALUES
('Eagles'), ('Tigers'), ('Sharks');

-- Matches
INSERT INTO matches (team1_id, team2_id, match_date) VALUES
(1, 2, '2025-07-01'),
(2, 3, '2025-07-05'),
(3, 1, '2025-07-10');

-- Scores
INSERT INTO scores (match_id, team_id, score) VALUES
(1, 1, 3), (1, 2, 1),  -- Eagles beat Tigers
(2, 2, 2), (2, 3, 2),  -- Tigers drew with Sharks
(3, 3, 0), (3, 1, 1);  -- Eagles beat Sharks
SELECT 
    t.name,
    SUM(CASE WHEN s.score > opp.score THEN 1 ELSE 0 END) AS wins,
    SUM(CASE WHEN s.score < opp.score THEN 1 ELSE 0 END) AS losses,
    SUM(CASE WHEN s.score = opp.score THEN 1 ELSE 0 END) AS draws
FROM scores s
JOIN teams t ON s.team_id = t.id
JOIN scores opp 
    ON s.match_id = opp.match_id 
    AND s.team_id <> opp.team_id
GROUP BY t.name
ORDER BY wins DESC;
SELECT 
    t.name,
    SUM(
        CASE 
            WHEN s.score > opp.score THEN 3
            WHEN s.score = opp.score THEN 1
            ELSE 0
        END
    ) AS points
FROM scores s
JOIN teams t ON s.team_id = t.id
JOIN scores opp 
    ON s.match_id = opp.match_id 
    AND s.team_id <> opp.team_id
GROUP BY t.name
ORDER BY points DESC, t.name;
SELECT 
    m.id AS match_id,
    t1.name AS team1,
    t2.name AS team2,
    s1.score AS score1,
    s2.score AS score2,
    m.match_date
FROM matches m
JOIN teams t1 ON m.team1_id = t1.id
JOIN teams t2 ON m.team2_id = t2.id
JOIN scores s1 ON m.id = s1.match_id AND t1.id = s1.team_id
JOIN scores s2 ON m.id = s2.match_id AND t2.id = s2.team_id
ORDER BY m.match_date;
