package com.johanchuqui.backend;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class PickController {
    private final JdbcClient db;

    public PickController(JdbcClient db) {
        this.db = db;
    }



    record NewPick(int userId, int matchId, String predictedResult, Integer predictedHomeGoals, Integer predictedAwayGoals){}
    @PostMapping("/picks")
    public void addPick(@RequestBody NewPick pick){
        db.sql("""
            INSERT INTO picks (user_id, match_id, predicted_result, predicted_home_goals, predicted_away_goals)
            VALUES (:userId, :matchId, :predictedResult, :predictedHomeGoals, :predictedAwayGoals)
            """)
            .param("userId", pick.userId())
            .param("matchId", pick.matchId())
            .param("predictedResult", pick.predictedResult())
            .param("predictedHomeGoals", pick.predictedHomeGoals())
            .param("predictedAwayGoals", pick.predictedAwayGoals())
            .update();
    }
}
