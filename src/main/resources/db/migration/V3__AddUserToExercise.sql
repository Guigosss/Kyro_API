-- user_id NULL = catalog exercise, visible to everyone
-- user_id filled = personal exercise, visible only to this user
ALTER TABLE exercise
    ADD COLUMN user_id INTEGER;

ALTER TABLE exercise
    ADD CONSTRAINT fk_exercise_on_user FOREIGN KEY (user_id) REFERENCES user_ (id);

-- How the exercise is measured: REPS, DURATION or BOTH
ALTER TABLE exercise
    ADD COLUMN measure VARCHAR(20) NOT NULL DEFAULT 'REPS';

-- A set can now have a duration, without weight or reps
ALTER TABLE workout_set
    ADD COLUMN duration_seconds INTEGER;
ALTER TABLE workout_set
    ALTER COLUMN weight DROP NOT NULL;
ALTER TABLE workout_set
    ALTER COLUMN reps DROP NOT NULL;

-- Personal exercises of Guigos (user 1), without muscle group because they are full body
INSERT INTO exercise (name, measure, user_id, created_at, updated_at, is_enabled) VALUES
('Uchi Komi', 'DURATION', 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true), -- 32
('Nage Komi', 'DURATION', 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true), -- 33
('Randori', 'DURATION', 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true), -- 34
('Swimming', 'DURATION', 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true); -- 35

-- Judo and swimming sets, in seconds
-- 2. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(60, 1, 2, 32), -- Uchi Komi
(60, 2, 2, 32),
(60, 3, 2, 32),
(60, 4, 2, 32),
(120, 1, 2, 33), -- Nage Komi
(120, 2, 2, 33),
(120, 3, 2, 33),
(240, 1, 2, 34), -- Randori
(240, 2, 2, 34),
(240, 3, 2, 34),
(240, 4, 2, 34),
(240, 5, 2, 34);

-- 4. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(60, 1, 4, 32), -- Uchi Komi
(60, 2, 4, 32),
(60, 3, 4, 32),
(120, 1, 4, 33), -- Nage Komi
(120, 2, 4, 33),
(120, 3, 4, 33),
(240, 1, 4, 34), -- Randori
(240, 2, 4, 34),
(240, 3, 4, 34),
(240, 4, 4, 34);

-- 5. Natation
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(1800, 1, 5, 35);

-- 7. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(75, 1, 7, 32), -- Uchi Komi
(75, 2, 7, 32),
(75, 3, 7, 32),
(75, 4, 7, 32),
(150, 1, 7, 33), -- Nage Komi
(150, 2, 7, 33),
(150, 3, 7, 33),
(240, 1, 7, 34), -- Randori
(240, 2, 7, 34),
(240, 3, 7, 34),
(240, 4, 7, 34),
(240, 5, 7, 34);

-- 9. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(60, 1, 9, 32), -- Uchi Komi
(60, 2, 9, 32),
(60, 3, 9, 32),
(60, 4, 9, 32),
(60, 5, 9, 32),
(120, 1, 9, 33), -- Nage Komi
(120, 2, 9, 33),
(120, 3, 9, 33),
(120, 4, 9, 33),
(240, 1, 9, 34), -- Randori
(240, 2, 9, 34),
(240, 3, 9, 34),
(240, 4, 9, 34),
(240, 5, 9, 34),
(240, 6, 9, 34);

-- 10. Natation
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(2100, 1, 10, 35);

-- 12. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(60, 1, 12, 32), -- Uchi Komi
(60, 2, 12, 32),
(60, 3, 12, 32),
(60, 4, 12, 32),
(120, 1, 12, 33), -- Nage Komi
(120, 2, 12, 33),
(120, 3, 12, 33),
(240, 1, 12, 34), -- Randori
(240, 2, 12, 34),
(240, 3, 12, 34),
(240, 4, 12, 34),
(240, 5, 12, 34);

-- 13. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(60, 1, 13, 32), -- Uchi Komi
(60, 2, 13, 32),
(60, 3, 13, 32),
(120, 1, 13, 33), -- Nage Komi
(120, 2, 13, 33),
(120, 3, 13, 33),
(240, 1, 13, 34), -- Randori
(240, 2, 13, 34),
(240, 3, 13, 34),
(240, 4, 13, 34);

-- 14. Natation
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(1800, 1, 14, 35);

-- 16. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(75, 1, 16, 32), -- Uchi Komi
(75, 2, 16, 32),
(75, 3, 16, 32),
(75, 4, 16, 32),
(150, 1, 16, 33), -- Nage Komi
(150, 2, 16, 33),
(150, 3, 16, 33),
(240, 1, 16, 34), -- Randori
(240, 2, 16, 34),
(240, 3, 16, 34),
(240, 4, 16, 34),
(240, 5, 16, 34);

-- 18. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(60, 1, 18, 32), -- Uchi Komi
(60, 2, 18, 32),
(60, 3, 18, 32),
(60, 4, 18, 32),
(60, 5, 18, 32),
(120, 1, 18, 33), -- Nage Komi
(120, 2, 18, 33),
(120, 3, 18, 33),
(120, 4, 18, 33),
(240, 1, 18, 34), -- Randori
(240, 2, 18, 34),
(240, 3, 18, 34),
(240, 4, 18, 34),
(240, 5, 18, 34),
(240, 6, 18, 34);

-- 19. Natation
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(2100, 1, 19, 35);

-- 21. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(60, 1, 21, 32), -- Uchi Komi
(60, 2, 21, 32),
(60, 3, 21, 32),
(60, 4, 21, 32),
(120, 1, 21, 33), -- Nage Komi
(120, 2, 21, 33),
(120, 3, 21, 33),
(240, 1, 21, 34), -- Randori
(240, 2, 21, 34),
(240, 3, 21, 34),
(240, 4, 21, 34),
(240, 5, 21, 34);

-- 22. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(60, 1, 22, 32), -- Uchi Komi
(60, 2, 22, 32),
(60, 3, 22, 32),
(120, 1, 22, 33), -- Nage Komi
(120, 2, 22, 33),
(120, 3, 22, 33),
(240, 1, 22, 34), -- Randori
(240, 2, 22, 34),
(240, 3, 22, 34),
(240, 4, 22, 34);

-- 23. Natation
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(1800, 1, 23, 35);

-- 25. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(75, 1, 25, 32), -- Uchi Komi
(75, 2, 25, 32),
(75, 3, 25, 32),
(75, 4, 25, 32),
(150, 1, 25, 33), -- Nage Komi
(150, 2, 25, 33),
(150, 3, 25, 33),
(240, 1, 25, 34), -- Randori
(240, 2, 25, 34),
(240, 3, 25, 34),
(240, 4, 25, 34),
(240, 5, 25, 34);

-- 27. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(60, 1, 27, 32), -- Uchi Komi
(60, 2, 27, 32),
(60, 3, 27, 32),
(60, 4, 27, 32),
(60, 5, 27, 32),
(120, 1, 27, 33), -- Nage Komi
(120, 2, 27, 33),
(120, 3, 27, 33),
(120, 4, 27, 33),
(240, 1, 27, 34), -- Randori
(240, 2, 27, 34),
(240, 3, 27, 34),
(240, 4, 27, 34),
(240, 5, 27, 34),
(240, 6, 27, 34);

-- 28. Natation
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(2100, 1, 28, 35);

-- 30. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(60, 1, 30, 32), -- Uchi Komi
(60, 2, 30, 32),
(60, 3, 30, 32),
(60, 4, 30, 32),
(120, 1, 30, 33), -- Nage Komi
(120, 2, 30, 33),
(120, 3, 30, 33),
(240, 1, 30, 34), -- Randori
(240, 2, 30, 34),
(240, 3, 30, 34),
(240, 4, 30, 34),
(240, 5, 30, 34);

-- 31. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(60, 1, 31, 32), -- Uchi Komi
(60, 2, 31, 32),
(60, 3, 31, 32),
(120, 1, 31, 33), -- Nage Komi
(120, 2, 31, 33),
(120, 3, 31, 33),
(240, 1, 31, 34), -- Randori
(240, 2, 31, 34),
(240, 3, 31, 34),
(240, 4, 31, 34);

-- 32. Natation
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(1800, 1, 32, 35);

-- 34. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(75, 1, 34, 32), -- Uchi Komi
(75, 2, 34, 32),
(75, 3, 34, 32),
(75, 4, 34, 32),
(150, 1, 34, 33), -- Nage Komi
(150, 2, 34, 33),
(150, 3, 34, 33),
(240, 1, 34, 34), -- Randori
(240, 2, 34, 34),
(240, 3, 34, 34),
(240, 4, 34, 34),
(240, 5, 34, 34);

-- 36. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(60, 1, 36, 32), -- Uchi Komi
(60, 2, 36, 32),
(60, 3, 36, 32),
(60, 4, 36, 32),
(60, 5, 36, 32),
(120, 1, 36, 33), -- Nage Komi
(120, 2, 36, 33),
(120, 3, 36, 33),
(120, 4, 36, 33),
(240, 1, 36, 34), -- Randori
(240, 2, 36, 34),
(240, 3, 36, 34),
(240, 4, 36, 34),
(240, 5, 36, 34),
(240, 6, 36, 34);

-- 37. Natation
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(2100, 1, 37, 35);

-- 39. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(60, 1, 39, 32), -- Uchi Komi
(60, 2, 39, 32),
(60, 3, 39, 32),
(60, 4, 39, 32),
(120, 1, 39, 33), -- Nage Komi
(120, 2, 39, 33),
(120, 3, 39, 33),
(240, 1, 39, 34), -- Randori
(240, 2, 39, 34),
(240, 3, 39, 34),
(240, 4, 39, 34),
(240, 5, 39, 34);

-- 40. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(60, 1, 40, 32), -- Uchi Komi
(60, 2, 40, 32),
(60, 3, 40, 32),
(120, 1, 40, 33), -- Nage Komi
(120, 2, 40, 33),
(120, 3, 40, 33),
(240, 1, 40, 34), -- Randori
(240, 2, 40, 34),
(240, 3, 40, 34),
(240, 4, 40, 34);

-- 41. Natation
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(1800, 1, 41, 35);

-- 43. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(75, 1, 43, 32), -- Uchi Komi
(75, 2, 43, 32),
(75, 3, 43, 32),
(75, 4, 43, 32),
(150, 1, 43, 33), -- Nage Komi
(150, 2, 43, 33),
(150, 3, 43, 33),
(240, 1, 43, 34), -- Randori
(240, 2, 43, 34),
(240, 3, 43, 34),
(240, 4, 43, 34),
(240, 5, 43, 34);

-- 45. Judo
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(60, 1, 45, 32), -- Uchi Komi
(60, 2, 45, 32),
(60, 3, 45, 32),
(60, 4, 45, 32),
(60, 5, 45, 32),
(120, 1, 45, 33), -- Nage Komi
(120, 2, 45, 33),
(120, 3, 45, 33),
(120, 4, 45, 33),
(240, 1, 45, 34), -- Randori
(240, 2, 45, 34),
(240, 3, 45, 34),
(240, 4, 45, 34),
(240, 5, 45, 34),
(240, 6, 45, 34);

-- 46. Natation
INSERT INTO workout_set (duration_seconds, order_index, session_id, exercise_id) VALUES
(2100, 1, 46, 35);
