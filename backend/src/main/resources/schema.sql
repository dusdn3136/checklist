-- === Weekly Checklist schema (MySQL 8+) ===
-- 테이블/인덱스/제약 포함, utf8mb4 기본

-- 안전한 기본값
SET NAMES utf8mb4;
SET time_zone = '+09:00';

-- 1) 주(월~금 한 묶음)
CREATE TABLE IF NOT EXISTS weeks (
                                     id BIGINT PRIMARY KEY AUTO_INCREMENT,
                                     week_start_date DATE NOT NULL,                                   -- 해당 주의 월요일 날짜
                                     created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                     CONSTRAINT uq_weeks_start UNIQUE (week_start_date)               -- 같은 주 중복 생성 방지
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2) 작업(요일별/기한 없음)
CREATE TABLE IF NOT EXISTS tasks (
                                     id BIGINT PRIMARY KEY AUTO_INCREMENT,
                                     week_id BIGINT NULL,                                             -- 주간 작업이면 값 존재, 기한 없음이면 NULL
                                     day ENUM('MON','TUE','WED','THU','FRI') NULL,                    -- 주간 작업이면 값 존재, 기한 없음이면 NULL
    title VARCHAR(200) NOT NULL,                                     -- 작업 제목
    priority ENUM('HIGH','MEDIUM','LOW') NOT NULL DEFAULT 'MEDIUM',  -- 우선순위
    status ENUM('TODO','IN_PROGRESS','DONE') NOT NULL DEFAULT 'TODO',-- 상태
    due_date DATE NULL,                                              -- 마감일(선택)
    note VARCHAR(1000) NULL,                                         -- 메모
    sort_order INT NOT NULL DEFAULT 0,                               -- 같은 칸 내 표시 순서
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted_at DATETIME NULL,                                        -- 소프트 삭제용
    CONSTRAINT fk_tasks_week FOREIGN KEY (week_id) REFERENCES weeks(id)
                                                           ON UPDATE CASCADE ON DELETE SET NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 조회 최적화 인덱스
-- CREATE INDEX IF NOT EXISTS ix_tasks_week_day ON tasks (week_id, day, sort_order);
-- CREATE INDEX IF NOT EXISTS ix_tasks_status   ON tasks (status);
-- CREATE INDEX IF NOT EXISTS ix_tasks_due      ON tasks (due_date);

-- (선택) 개발 편의를 위한 샘플 데이터
-- 주: 이번 주 월요일 예시로 넣고 싶다면 아래 주석 해제해서 날짜만 맞춰 쓰세요.
-- INSERT INTO weeks (week_start_date) VALUES ('2025-08-25');

-- (선택) 샘플 작업들
-- INSERT INTO tasks (week_id, day, title, priority, status, due_date, note, sort_order)
-- VALUES
--   (1, 'MON', '팀 회의 준비', 'HIGH', 'IN_PROGRESS', '2025-08-25', '회의자료', 0),
--   (1, 'TUE', '주간 보고서 작성', 'MEDIUM', 'TODO', '2025-08-26', '', 0);

-- (선택) 기한 없는 작업(week_id/day 둘 다 NULL)
-- INSERT INTO tasks (week_id, day, title, priority, status, note, sort_order)
-- VALUES (NULL, NULL, '아이디어 브레인스토밍', 'HIGH', 'TODO', '메모', 0);