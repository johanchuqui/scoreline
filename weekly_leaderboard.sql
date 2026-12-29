WITH results AS (  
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
    JOIN matches ON matches.id = picks.match_id
    WHERE matches.status = 'finished' AND matches.round_id = 1
)
SELECT username, 
    SUM (
    CASE
        WHEN predicted_home_goals = home_goals AND predicted_away_goals = away_goals THEN 5
        WHEN predicted_result = actual_result THEN 3
        ELSE 0
    END) AS total_points
FROM results
GROUP BY username
ORDER BY total_points DESC;