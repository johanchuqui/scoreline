DROP TABLE IF EXISTS users, teams, rounds, matches, picks;

CREATE TABLE teams (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);

CREATE TABLE users (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    is_admin BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE rounds (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    number INT NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    CHECK (end_date > start_date)
);

CREATE TABLE matches (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    competition TEXT NOT NULL,
    round_id INT NOT NULL REFERENCES rounds(id),
    kickoff_time TIMESTAMPTZ NOT NULL,
    home_team_id INT NOT NULL REFERENCES teams(id),
    away_team_id INT NOT NULL REFERENCES teams(id),
    home_goals INT,
    away_goals INT,
    status TEXT NOT NULL DEFAULT 'scheduled',
    CHECK (home_team_id <> away_team_id),
    CHECK (status IN ('scheduled', 'postponed', 'finished'))
);

CREATE TABLE picks (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(id),
    match_id INT NOT NULL REFERENCES matches(id),
    predicted_result TEXT NOT NULL,
    predicted_home_goals INT,
    predicted_away_goals INT,
    CHECK (predicted_result IN ('home', 'draw', 'away')),
    UNIQUE (user_id, match_id)
);