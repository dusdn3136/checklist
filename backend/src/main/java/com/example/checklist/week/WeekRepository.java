package com.example.checklist.week;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.sql.Date;
import java.sql.PreparedStatement;

@Repository
public class WeekRepository {
    private final JdbcTemplate jdbc;

    public WeekRepository(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    // 특정 주(월요일 날짜) 찾기
    public Week findByStart(Date monday) {
        return jdbc.query(
                "SELECT id, week_start_date FROM weeks WHERE week_start_date = ?",
                rs -> rs.next() ? new Week(rs.getLong("id"), rs.getDate("week_start_date").toString()) : null,
                monday //결과가 있으면 new Week(), 없으면 null 반환 -> 이미 존재하는 주인지 체크할 때 사용
        );
    }

    // 새로운 주 추가
    public Week insert(Date monday) {
        KeyHolder kh = new GeneratedKeyHolder();
        jdbc.update(con -> {
            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO weeks (week_start_date) VALUES (?)",
                    new String[] {"id"}
            );
            ps.setDate(1, monday);
            return ps;
        }, kh);
        Long id = kh.getKey().longValue();
        return new Week(id, monday.toString());
    }

}
