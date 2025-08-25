package com.example.checklist.week;

import org.springframework.stereotype.Service;

import java.sql.Date;

@Service
public class WeekService {

    private final WeekRepository weekRepository;

    public WeekService(WeekRepository weekRepository) {
        this.weekRepository = weekRepository;
    }

    // 주 생성 (이미 있으면 기존 주 반환)
    public Week createOrGetWeek(Date monday) {
        Week existing = weekRepository.findByStart(monday);
        if (existing != null) {
            return existing;
        }
        return weekRepository.insert(monday);
    }

}
