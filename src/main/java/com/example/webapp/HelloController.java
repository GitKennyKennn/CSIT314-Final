package com.example.webapp;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.jdbc.core.JdbcTemplate;

@RestController
public class HelloController {

    private final JdbcTemplate jdbcTemplate;

    public HelloController(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @GetMapping("/")
    public String hello() {
        return "Hello World! CSIT314 Final Project - Kenneth Aguilar";
    }

    @GetMapping("/db")
    public String database() {
        Integer result = jdbcTemplate.queryForObject(
            "SELECT 1", Integer.class
        );
        return "Database connection successful: " + result;
    }
}

