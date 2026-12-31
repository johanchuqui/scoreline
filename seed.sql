INSERT INTO teams (name) VALUES ('Manchester United'), ('Liverpool');

INSERT INTO rounds (number, start_date, end_date)
VALUES (1, '2027-03-26', '2027-04-01');

INSERT INTO matches (competition, round_id, kickoff_time, home_team_id, away_team_id)
VALUES ('Premier League', 1, '2027-03-27 12:30-04', 1, 2);

INSERT INTO users (username, email, password_hash)
VALUES ('ana', 'ana@example.com', 'fake');

INSERT INTO users (username, email, password_hash)
VALUES ('ben', 'ben@example.com', 'fake');

INSERT INTO users (username, email, password_hash)
VALUES ('cam', 'cam@example.com', 'fake');

INSERT INTO matches (competition, round_id, kickoff_time, home_team_id, away_team_id, home_goals, away_goals, status)
VALUES ('Premier League', 1, '2027-03-31 15:00-04', 2, 1, 2, 0, 'finished');

UPDATE matches
SET home_goals = 1, away_goals = 1, status = 'finished'
WHERE id = 1;

INSERT INTO picks (user_id, match_id, predicted_result, predicted_home_goals, predicted_away_goals)
VALUES (1, 1, 'draw', 1, 1), 
    (1, 2, 'home', 3, 1), 
    (2, 1, 'draw', NULL, NULL), 
    (2, 2, 'away', 0, 1), 
    (3, 1, 'home', 2, 1), 
    (3, 2, 'home', 2, 0);

INSERT INTO rounds (number, start_date, end_date)
VALUES (2, '2027-04-02', '2027-04-08');

INSERT INTO matches (competition, round_id, kickoff_time, home_team_id, away_team_id)
VALUES ('Premier League', 2, '2027-04-03 12:30-04', 1, 2);

INSERT INTO matches (competition, round_id, kickoff_time, home_team_id, away_team_id)
VALUES ('Premier League', 2, '2027-04-04 11:00-04', 2, 1);