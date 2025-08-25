package com.example.checklist.task;

public record Task (Long id,
                    Long weekId,          // 주간 작업이면 값, 기한없음이면 null
                    String day,           // "MON" | "TUE" | "WED" | "THU" | "FRI" | null
                    String title,
                    String priority,      // "HIGH" | "MEDIUM" | "LOW"
                    String status,        // "TODO" | "IN_PROGRESS" | "DONE"
                    LocalDate dueDate,    // null 가능
                    String note,          // null 가능
                    Integer sortOrder,    // 같은 칸 내 순서
                    LocalDateTime createdAt,
                    LocalDateTime updatedAt,
                    LocalDateTime deletedAt) { }
