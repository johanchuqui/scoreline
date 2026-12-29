    SELECT users.username,
        picks.predicted_result,
        picks.predicted_home_goals,
        picks.predicted_away_goals,
        matches.home_goals,
        matches.away_goals,
        CASE 
            WHEN matches.home_goals > matches.away_goals THEN 'home'
            WHEN matches.home_goals < matches.away_goals THEN 'away'
            ELSE 'draw'
        END AS actual_result
    FROM picks
    JOIN users ON users.id = picks.user_id
    JOIN matches ON matches.id = picks.match_id;