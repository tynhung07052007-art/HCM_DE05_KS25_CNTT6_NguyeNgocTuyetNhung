CREATE DATABASE ESportsManagement;
USE ESportsManagement;

CREATE TABLE team(
    team_id INT PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    owner VARCHAR(200),
    founded_year YEAR
);

CREATE TABLE player(
    player_id INT PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    nickname_player VARCHAR(100),
    index_player VARCHAR(100),
    salary DECIMAL(15,2) NOT NULL CHECK(salary > 0),
    team_id INT,
    FOREIGN KEY (team_id) REFERENCES team(team_id)
);

CREATE TABLE matchs (
    match_id INT PRIMARY KEY,
    time_start DATETIME NOT NULL,
    result VARCHAR(20)
);

CREATE TABLE match_statistic (
    match_id INT,
    player_id INT,
    kills INT DEFAULT 0,
    deaths INT DEFAULT 0,
    assist INT DEFAULT 0,
    PRIMARY KEY (match_id, player_id),
    FOREIGN KEY (match_id) REFERENCES matchs(match_id),
    FOREIGN KEY (player_id) REFERENCES player(player_id)
);

ALTER TABLE matchs
ADD COLUMN Prizes DECIMAL(18,2);

ALTER TABLE team
RENAME COLUMN country TO Area;

DROP TABLE match_statistic;
DROP TABLE matchs;

ALTER TABLE player 
MODIFY COLUMN index_player VARCHAR(100);

INSERT INTO team (team_id, team_name, country, owner, founded_year) 
VALUES
(1, 'Saigon Phantom', 'Vietnam', 'Nguyen Van A', 2018),
(2, 'Team Flash', 'Vietnam', 'Tran Van B', 2017),
(3, 'GAM Esports', 'Vietnam', 'Le Van C', 2014),
(4, 'Vikings Esports', 'Vietnam', NULL, 2020),
(5, 'Cerberus Esports', 'Vietnam', 'Pham Van D', 2016);

INSERT INTO player  
VALUES
(101, 'Đinh Tấn Khoa', 'Khoa', 'Support lane', 87000000, 1),
(102, 'Lương Hoàng Phúc', 'Fish', 'Mid lane', 52000000, 1),
(103, 'Nguyễn Như Đức', 'Shin', 'Abyssal Dragon Lane', 98000000, 2),
(104, 'Nguyễn Đức Chiến', 'ADC', 'Jungler lane', 187000000, 2),
(105, 'Thóng Lai Bâng', 'Lai Bâng', 'Dark Slayer Lane', 149000000, 3);

INSERT INTO matchs 
VALUES
(201, '2024-05-01 18:00:00', 'Win', 5000),
(202, '2024-05-02 19:00:00', 'Lose', 3000),
(203, '2024-05-03 20:00:00', 'Win', 7000),
(204, '2024-05-04 18:30:00', 'Draw', 4000),
(205, '2024-05-05 21:00:00', 'Win', 6000);

INSERT INTO match_statistic (match_id, player_id, kills, deaths, assist) 
VALUES
(201, 101, 5, 2, 7),
(201, 102, 3, 1, 10),
(202, 103, 6, 4, 5),
(203, 104, 8, 3, 6),
(204, 105, 4, 5, 2);
SET SQL_SAFE_UPDATES = 0;
UPDATE player
SET salary = salary * 1.2  
WHERE index_player = 'Jungler';

DELETE FROM team
WHERE owner IS NULL;
SET SQL_SAFE_UPDATES = 1;

SELECT player_id, full_name, nickname_player, salary
FROM player
WHERE salary BETWEEN 50000000 AND 150000000;

SELECT *
FROM matchs 
WHERE match_id = 'MS_007';

SELECT player.nickname_player, player.index_player
FROM player, team
WHERE player.team_id = team.team_id
AND team.country = 'Vietnam';