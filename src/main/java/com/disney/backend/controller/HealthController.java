package com.disney.backend.controller;

import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.Map;

@RestController
@RequestMapping("/api/v1")
@CrossOrigin(origins = {"http://localhost:3000", "http://frontend:3000"})
public class HealthController {

    @GetMapping("/health")
    public Map<String, Object> health() {
        return Map.of(
            "statusdsakjdakljda", "OK",
            "timestamp", LocalDateTime.now(),
            "service", "Disney Backend Spring",
            "version", "1.0.0"
        );
    }

    @GetMapping("/hello")
    public Map<String, String> hello(@RequestParam(defaultValue = "World") String name) {
        return Map.of(
            "message", "Hello " + name + " from Disney Backend!",
            "emoji", "🏰✨🎭"  // 🎭を追加してホットリロードテスト
        );
    }
}
