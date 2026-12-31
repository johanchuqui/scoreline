package com.johanchuqui.backend;

import java.util.List;
import java.util.Map;

import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class MatchController {
    private final JdbcClient db;

    public MatchController(JdbcClient db) {this.db = db;}

    @GetMapping("/rounds/{roundId}/matches")
    public List<Map<String, Object>> listMatches(@PathVariable int roundId){
        String sql = """
            SELECT matches.id,
                home.name AS home_team,
                away.name AS away_team,
                matches.kickoff_time,
                matches.status,
                matches.home_goals,
                matches.away_goals
            FROM matches
            JOIN teams home ON home.id = matches.home_team_id
            JOIN teams away ON away.id = matches.away_team_id
            WHERE matches.round_id = :roundId
            ORDER BY matches.kickoff_time
        """;
        return db.sql(sql)
        .param("roundId", roundId)
        .query()
        .listOfRows();
    }
}
