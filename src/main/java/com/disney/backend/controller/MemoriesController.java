package com.disney.backend.controller;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1")
@CrossOrigin(origins = {"http://localhost:3000", "http://frontend:3000"})
public class MemoriesController {

    @GetMapping("/memories")
    public Map<String, Object> getMemories() {
        // ユーザー情報（ネストしたMap）
        Map<String, Object> user = Map.of(
        		//("key", "value")
                "id", "usr_1234567890",
                "email", "user@example.com",
                "username", "string",
                "displayName", "string",
                "avatar", "string",
                "bio", "string",
                "followersCount", 0,
                "followingCount", 0,
                "joinedAt", LocalDateTime.now()
        );

        // Memoryオブジェクト1件
        Map<String, Object> memory = Map.of(
                "id", "mem_1234567890",
                "userId", "string",
                "user", user,
                "title", "string",
                "content", "string",
                "images", List.of("string"),
                "magicRating", 5,
                "createdAt", LocalDateTime.now(),
                "likes", 0,
                "commentsCount", 0
        );

        // Pagination（ページ情報）
        Map<String, Object> pagination = Map.of(
                "page", 0,
                "limit", 0,
                "total", 0,
                "totalPages", 0,
                "hasNext", true,
                "hasPrev", true
        );

        // 最終的に返す全体構造
        return Map.of(
                "memories", List.of(memory),
                "pagination", pagination
        );
    }
}
