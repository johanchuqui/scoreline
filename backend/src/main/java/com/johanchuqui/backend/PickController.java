package com.johanchuqui.backend;

import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

@RestController
public class PickController {
    private final JdbcClient db;

    public PickController(JdbcClient db) {
        this.db = db;
    }

    record NewPick(int userId, int matchId, String predictedResult, Integer predictedHomeGoals, Integer predictedAwayGoals){}

    @PostMapping("/picks")
    public void addPick(@RequestBody NewPick pick){
        boolean open = db.sql("""
            SELECT status = 'scheduled' AND now() < kickoff_time - INTERVAL '15 minutes'
            FROM matches 
            WHERE id = :matchId
            """)
            .param("matchId", pick.matchId())
            .query(Boolean.class)
            .optional()
            .orElse(false);
        if(!open) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "Picks are closed for this match");
        }

        int picksInRound = db.sql("""
            SELECT COUNT(*)
            FROM picks
            JOIN matches ON matches.id = picks.match_id
            WHERE picks.user_id = :userId
            AND matches.round_id = (SELECT round_id FROM matches WHERE id = :matchId)
            AND picks.match_id <> :matchId
            """)
            .param("userId", pick.userId())
            .param("matchId", pick.matchId())
            .query(Integer.class)
            .single();
        if(picksInRound >= 8){
                throw new ResponseStatusException(HttpStatus.CONFLICT, "Used all 8 picks for this round");
        }
    
        db.sql("""
            INSERT INTO picks (user_id, match_id, predicted_result, predicted_home_goals, predicted_away_goals)
            VALUES (:userId, :matchId, :predictedResult, :predictedHomeGoals, :predictedAwayGoals)
            ON CONFLICT (user_id, match_id)
            DO UPDATE SET
                predicted_result = EXCLUDED.predicted_result,
                predicted_home_goals = EXCLUDED.predicted_home_goals,
                predicted_away_goals = EXCLUDED.predicted_away_goals
    
            """)
            .param("userId", pick.userId())
            .param("matchId", pick.matchId())
            .param("predictedResult", pick.predictedResult())
            .param("predictedHomeGoals", pick.predictedHomeGoals())
            .param("predictedAwayGoals", pick.predictedAwayGoals())
            .update();
    }
}
