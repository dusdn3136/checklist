package com.example.checklist.week;

import org.springframework.web.bind.annotation.*;

import java.sql.Date;

@RestController
@RequestMapping("/weeks")
public class WeekController {

    private final WeekService weekService;

    public WeekController(WeekService weekService) {
        this.weekService = weekService;
    }

    // 새로운 주 생성 (이미 있으면 기존 주 반환)
    @PostMapping
    public Week createWeek(@RequestParam("monday") String mondayStr) {
        Date monday = Date.valueOf(mondayStr); // "2025-08-25" 이런 문자열을 Date로 변환
        return weekService.createOrGetWeek(monday);
    }
}
