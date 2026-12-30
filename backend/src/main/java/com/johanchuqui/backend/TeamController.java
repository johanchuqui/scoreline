package com.johanchuqui.backend;

import java.util.List;
import java.util.Map;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class TeamController {

    private final JdbcClient db;

    public TeamController(JdbcClient db) {
        this.db = db;
    }

    @GetMapping("/teams")
    public List<Map<String, Object>> teams() {
        return db.sql("SELECT id, name FROM teams").query().listOfRows();
    }
}