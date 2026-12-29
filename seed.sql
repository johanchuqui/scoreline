INSERT INTO teams (name) VALUES ('Manchester United'), ('Liverpool');

INSERT INTO rounds (number, start_date, end_date)
VALUES (1, '2027-03-26', '2027-04-01');

INSERT INTO matches (competition, round_id, kickoff_time, home_team_id, away_team_id)
VALUES ('Premier League', 1, '2027-03-27 12:30-04', 1, 2);

INSERT INTO users (username, email, password_hash)
VALUES ('ana', 'ana@example.com', 'fake');

INSERT INTO picks (user_id, match_id, predicted_result, predicted_home_goals, predicted_away_goals)
VALUES (1, 1, 'draw', 1, 1);