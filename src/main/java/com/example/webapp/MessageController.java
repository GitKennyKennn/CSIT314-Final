package com.example.webapp;

import org.springframework.web.bind.annotation.*;
import org.springframework.jdbc.core.JdbcTemplate;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/messages")
public class MessageController {

    private final JdbcTemplate jdbcTemplate;

    public MessageController(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @PostMapping
    public Map<String, String> addMessage(
            @RequestBody Map<String, String> message) {

        jdbcTemplate.update(
            "INSERT INTO messages (content) VALUES (?)",
            message.get("content")
        );

        return Map.of("status", "Message saved successfully");
    }

    @GetMapping
    public List<Map<String, Object>> getMessages() {
        return jdbcTemplate.queryForList(
            "SELECT * FROM messages"
        );
    }
}




