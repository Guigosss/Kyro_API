-- Insert roles
INSERT INTO role_ (name) VALUES ('USER');
INSERT INTO role_ (name) VALUES ('ADMIN');

-- Insert users
INSERT INTO user_ (username, password, role_id, created_at, updated_at)
VALUES ('Guigos', '$2a$10$T.hS506DjX00K6WKB.FzhO8r1Gs1p0Rt5LcrVH5SSkdK.waPLjFl6', 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO user_ (username, password, role_id, created_at, updated_at)
VALUES ('Guigui', '$2a$10$T.hS506DjX00K6WKB.FzhO8r1Gs1p0Rt5LcrVH5SSkdK.waPLjFl6', 2, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- Insert muscle groups
INSERT INTO muscle_group (name) VALUES ('Chest');
INSERT INTO muscle_group (name) VALUES ('Back');
INSERT INTO muscle_group (name) VALUES ('Biceps');
INSERT INTO muscle_group (name) VALUES ('Triceps');
INSERT INTO muscle_group (name) VALUES ('Shoulder');
INSERT INTO muscle_group (name) VALUES ('Ischio');
INSERT INTO muscle_group (name) VALUES ('Quadriceps');
INSERT INTO muscle_group (name) VALUES ('Glutes');
INSERT INTO muscle_group (name) VALUES ('Calves');

-- Insert exercises
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Bench Press', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Incline Dumbbell Press', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Pull Up', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Rowing Bar', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Biceps Curl', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Triceps Extension', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Squat', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Legs Press', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Leg Curl', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Calf Raise', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Deadlift', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);

INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Incline Smith Press', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Machine Fly', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Dumbbell Fly', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Triceps Dips', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Seated Dip Machine', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Lateral Raise', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Seated Lateral Raise', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Cable Lateral Raise', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Dumbbell Shoulder Press', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Smith Shoulder Press', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Dumbbell Shrug', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Reverse Fly Machine', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Seated Row Machine', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Straight Arm Pulldown', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Hammer Curl', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Preacher Curl', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Machine Preacher Curl', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Rope Cable Curl', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Hack Squat', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);
INSERT INTO exercise (name, created_at, updated_at, is_enabled) VALUES ('Leg Extension', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, true);

-- Insert exercise muscle groups
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (1, 1);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (1, 4);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (1, 5);

INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (2, 1);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (2, 4);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (2, 5);

INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (3, 2);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (3, 3);

INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (4, 2);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (4, 3);

INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (5, 3);

INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (6, 4);

INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (7, 7);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (7, 8);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (7, 6);

INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (8, 7);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (8, 8);

INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (9, 6);

INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (10, 9);

INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (11, 8);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (11, 6);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (11, 7);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (11, 2);

-- Incline Smith Press
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (12, 1);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (12, 4);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (12, 5);
-- Machine Fly
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (13, 1);
-- Dumbbell Fly
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (14, 1);
-- Triceps Dips
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (15, 4);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (15, 1);
-- Seated Dip Machine
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (16, 4);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (16, 1);
-- Lateral Raise
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (17, 5);
-- Seated Lateral Raise
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (18, 5);
-- Cable Lateral Raise
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (19, 5);
-- Dumbbell Shoulder Press
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (20, 5);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (20, 4);
-- Smith Shoulder Press
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (21, 5);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (21, 4);
-- Dumbbell Shrug
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (22, 2);
-- Reverse Fly Machine
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (23, 5);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (23, 2);
-- Seated Row Machine
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (24, 2);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (24, 3);
-- Straight Arm Pulldown
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (25, 2);
-- Hammer Curl
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (26, 3);
-- Preacher Curl
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (27, 3);
-- Machine Preacher Curl
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (28, 3);
-- Rope Cable Curl
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (29, 3);
-- Hack Squat
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (30, 7);
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (30, 8);
-- Leg Extension
INSERT INTO exercise_musclegroup (exercise_id, musclegroup_id) VALUES (31, 7);

-- Insert workout sessions
INSERT INTO workout_session (name, date, duration_seconds, notes, user_id, is_enabled)
SELECT name, date_trunc('week', CURRENT_DATE)::date - days, duration_seconds, notes, 1, true
FROM (VALUES
    (70, 'Arms Day', 2940, 'Bon pump sur les biceps, 64 kg à la machine sur la dernière série.'),
    (68, 'Judo', 6300, '5 randoris. Reprise tranquille, le cardio a tenu.'),
    (67, 'Push Day', 4080, '100 kg x 8 propre au couché, puis un single à 120 kg. Bonne séance.'),
    (66, 'Judo', 5400, '4 randoris. Fatigué de la veille, les bras étaient lourds.'),
    (65, 'Natation', 1800, '500 m. Rythme régulier, ça détend bien après le judo.'),
    (63, 'Pull Day', 2820, 'Tractions lestées à +50 kg pour 2 reps, deux fois. Très content.'),
    (61, 'Judo', 6300, '5 randoris. Bon rythme sur les uchi komi, 100 au total.'),
    (60, 'Legs Day', 2220, 'Séance courte. 140 kg au squat, mais c''était dur.'),
    (59, 'Judo', 6300, '6 randoris. Grosse séance, plus de jus sur le dernier combat.'),
    (58, 'Natation', 2100, '500 m. Jambes lourdes, plus lent que la semaine passée.'),
    (56, 'Pecs Squats', 4680, 'Séance trop longue : après le squat à 140 kg, plus assez de force au couché.'),
    (54, 'Judo', 6300, '5 randoris. Séance normale.'),
    (52, 'Judo', 5400, '4 randoris. Moins de volume, concentré sur la technique.'),
    (51, 'Natation', 1800, '500 m. Bonnes sensations, 5 min de moins que samedi dernier.'),
    (49, 'Push Day', 3960, 'Encore 120 kg au couché. Haltères de 42 kg trop lourds, seulement 4 reps.'),
    (47, 'Judo', 6300, '5 randoris. Bonne intensité du début à la fin.'),
    (46, 'Épaules', 2880, 'Développé Smith jusqu''à 90 kg, les épaules ont bien chauffé.'),
    (45, 'Judo', 6300, '6 randoris. Épaules fatiguées de la veille, garde difficile à tenir.'),
    (44, 'Natation', 2100, '500 m. Juste pour récupérer, sans forcer.'),
    (42, 'Pull Day', 3000, 'Une seule série à +50 kg aux tractions, un peu moins bien que la dernière fois.'),
    (40, 'Judo', 6300, '5 randoris. Rien de spécial, séance correcte.'),
    (38, 'Judo', 5400, '4 randoris. Pas très motivé, mais content d''être venu.'),
    (37, 'Natation', 1800, '500 m. Bonne respiration, je me sens plus à l''aise dans l''eau.'),
    (35, 'Push Day avec le brow', 4680, '130 kg au couché ! Pas encore maîtrisé, mais c''est passé.'),
    (33, 'Judo', 6300, '5 randoris. Très bonne séance, les projections passaient bien.'),
    (32, 'Squats/Mollets', 2580, 'Pas de 140 kg aujourd''hui, je suis resté à 120 kg pour 2 reps.'),
    (31, 'Judo', 6300, '6 randoris. Courbatures aux jambes, mais j''ai tenu les 6 combats.'),
    (30, 'Natation', 2100, '500 m. Fatigué par la semaine, rythme lent.'),
    (28, 'Pull Day', 3180, 'Petite forme : une seule rep à +50 kg et plus léger aux curls.'),
    (26, 'Judo', 6300, '5 randoris. Séance normale, bon travail en nage komi.'),
    (24, 'Judo', 5400, '4 randoris. Séance plus légère, ça fait du bien.'),
    (23, 'Natation', 1800, '500 m. Bon rythme, peu de pauses.'),
    (21, 'Épaules', 3120, 'Shrugs à 40 kg, mais seulement 4 reps à 90 kg au Smith.'),
    (19, 'Judo', 6300, '5 randoris. En forme, bonne attaque sur les premiers combats.'),
    (18, 'Push Day', 4020, 'Moins bien au couché, 100 kg x 5 seulement. Smith à 90 kg, ça rattrape.'),
    (17, 'Judo', 6300, '6 randoris. Dur physiquement, mais bon mental.'),
    (16, 'Natation', 2100, '500 m. Épaules lourdes, j''ai pris mon temps.'),
    (14, 'Squats dos', 3420, 'Retour à 140 kg au squat. Rowing à 134 kg, bonne séance complète.'),
    (12, 'Judo', 6300, '5 randoris. Séance correcte, un peu lent au démarrage.'),
    (10, 'Judo', 5400, '4 randoris. Bonne technique, moins de force que d''habitude.'),
    (9, 'Natation', 1800, '500 m. Bonne séance, sorti de l''eau en forme.'),
    (7, 'Épaules', 3120, 'Élévations jusqu''à 20 kg, première fois. Épaules bien congestionnées.'),
    (5, 'Judo', 6300, '5 randoris. Bon cardio, je récupère plus vite entre les combats.'),
    (4, 'Push Day', 3960, 'Deux fois 120 kg au couché et 100 kg à la machine fly. Meilleure séance push.'),
    (3, 'Judo', 6300, '6 randoris. Fin de semaine difficile, mais tous les combats sont faits.'),
    (2, 'Natation', 2100, '500 m. Plus lent, la semaine a été chargée.')
) AS s (days, name, duration_seconds, notes)
ORDER BY days DESC;

-- Insert workout sets

-- 1. Arms Day
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(20.0, 8, 1, 1, 27), -- Preacher Curl
(20.0, 8, 2, 1, 27),
(20.0, 8, 3, 1, 27),
(20.0, 10, 1, 1, 26), -- Hammer Curl
(24.0, 10, 2, 1, 26),
(26.0, 8, 3, 1, 26),
(50.0, 12, 1, 1, 28), -- Machine Preacher Curl
(54.0, 12, 2, 1, 28),
(59.0, 12, 3, 1, 28),
(64.0, 10, 4, 1, 28),
(20.3, 12, 1, 1, 29), -- Rope Cable Curl
(22.5, 12, 2, 1, 29),
(24.8, 10, 3, 1, 29),
(20.3, 15, 1, 1, 6), -- Triceps Extension
(22.5, 12, 2, 1, 6),
(24.8, 10, 3, 1, 6),
(0.0, 15, 1, 1, 15), -- Triceps Dips
(0.0, 15, 2, 1, 15),
(0.0, 15, 3, 1, 15),
(77.0, 12, 1, 1, 16), -- Seated Dip Machine
(82.0, 12, 2, 1, 16),
(86.0, 12, 3, 1, 16);

-- 3. Push Day
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(60.0, 15, 1, 3, 1), -- Bench Press
(80.0, 12, 2, 3, 1),
(100.0, 8, 3, 3, 1),
(120.0, 1, 4, 3, 1),
(34.0, 12, 1, 3, 2), -- Incline Dumbbell Press
(36.0, 10, 2, 3, 2),
(60.0, 15, 1, 3, 12), -- Incline Smith Press
(80.0, 12, 2, 3, 12),
(80.0, 12, 3, 3, 12),
(79.0, 12, 1, 3, 13), -- Machine Fly
(86.0, 10, 2, 3, 13),
(86.0, 10, 3, 3, 13),
(14.0, 20, 1, 3, 17), -- Lateral Raise
(14.0, 20, 2, 3, 17),
(14.0, 20, 3, 3, 17),
(20.3, 12, 1, 3, 6), -- Triceps Extension
(22.5, 12, 2, 3, 6),
(22.5, 12, 3, 3, 6);

-- 6. Pull Day
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(0.0, 20, 1, 6, 3), -- Pull Up
(20.0, 12, 2, 6, 3),
(30.0, 8, 3, 6, 3),
(40.0, 5, 4, 6, 3),
(50.0, 2, 5, 6, 3),
(50.0, 2, 6, 6, 3),
(0.0, 15, 7, 6, 3),
(20.3, 12, 1, 6, 25), -- Straight Arm Pulldown
(22.5, 12, 2, 6, 25),
(22.5, 12, 3, 6, 25),
(20.0, 10, 1, 6, 26), -- Hammer Curl
(24.0, 10, 2, 6, 26),
(24.0, 8, 3, 6, 26),
(15.0, 15, 1, 6, 27), -- Preacher Curl
(15.0, 15, 2, 6, 27),
(15.0, 15, 3, 6, 27),
(22.5, 12, 1, 6, 29), -- Rope Cable Curl
(22.5, 12, 2, 6, 29),
(24.8, 12, 3, 6, 29);

-- 8. Legs Day
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(60.0, 12, 1, 8, 7), -- Squat
(100.0, 5, 2, 8, 7),
(120.0, 2, 3, 8, 7),
(140.0, 1, 4, 8, 7),
(80.0, 20, 1, 8, 10), -- Calf Raise
(100.0, 20, 2, 8, 10),
(100.0, 20, 3, 8, 10),
(66.0, 12, 1, 8, 31), -- Leg Extension
(73.0, 12, 2, 8, 31),
(79.0, 8, 3, 8, 31);

-- 11. Pecs Squats
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(60.0, 10, 1, 11, 7), -- Squat
(100.0, 5, 2, 11, 7),
(120.0, 2, 3, 11, 7),
(140.0, 1, 4, 11, 7),
(40.0, 10, 1, 11, 30), -- Hack Squat
(60.0, 10, 2, 11, 30),
(80.0, 8, 3, 11, 30),
(60.0, 15, 1, 11, 1), -- Bench Press
(80.0, 12, 2, 11, 1),
(100.0, 4, 3, 11, 1),
(100.0, 6, 4, 11, 1),
(110.0, 1, 5, 11, 1),
(60.0, 15, 1, 11, 12), -- Incline Smith Press
(80.0, 10, 2, 11, 12),
(80.0, 10, 3, 11, 12),
(0.0, 15, 1, 11, 15), -- Triceps Dips
(0.0, 15, 2, 11, 15),
(0.0, 15, 3, 11, 15),
(79.0, 10, 1, 11, 13), -- Machine Fly
(86.0, 8, 2, 11, 13),
(86.0, 8, 3, 11, 13);

-- 15. Push Day
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(60.0, 15, 1, 15, 1), -- Bench Press
(80.0, 12, 2, 15, 1),
(100.0, 8, 3, 15, 1),
(120.0, 1, 4, 15, 1),
(32.0, 12, 1, 15, 2), -- Incline Dumbbell Press
(36.0, 10, 2, 15, 2),
(42.0, 4, 3, 15, 2),
(20.3, 12, 1, 15, 6), -- Triceps Extension
(20.3, 12, 2, 15, 6),
(20.3, 12, 3, 15, 6),
(12.0, 25, 1, 15, 17), -- Lateral Raise
(16.0, 20, 2, 15, 17),
(18.0, 12, 3, 15, 17),
(60.0, 15, 1, 15, 12), -- Incline Smith Press
(70.0, 15, 2, 15, 12),
(80.0, 8, 3, 15, 12),
(0.0, 15, 1, 15, 15), -- Triceps Dips
(0.0, 15, 2, 15, 15),
(0.0, 15, 3, 15, 15);

-- 17. Épaules
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(60.0, 15, 1, 17, 21), -- Smith Shoulder Press
(70.0, 15, 2, 17, 21),
(80.0, 12, 3, 17, 21),
(90.0, 6, 4, 17, 21),
(4.5, 15, 1, 17, 19), -- Cable Lateral Raise
(4.5, 15, 2, 17, 19),
(4.5, 15, 3, 17, 19),
(28.0, 12, 1, 17, 20), -- Dumbbell Shoulder Press
(30.0, 8, 2, 17, 20),
(30.0, 8, 3, 17, 20),
(32.0, 12, 1, 17, 22), -- Dumbbell Shrug
(34.0, 12, 2, 17, 22),
(36.0, 12, 3, 17, 22),
(52.0, 15, 1, 17, 23), -- Reverse Fly Machine
(59.0, 12, 2, 17, 23),
(66.0, 12, 3, 17, 23),
(12.0, 20, 1, 17, 17), -- Lateral Raise
(14.0, 20, 2, 17, 17),
(16.0, 15, 3, 17, 17);

-- 20. Pull Day
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(0.0, 20, 1, 20, 3), -- Pull Up
(20.0, 12, 2, 20, 3),
(30.0, 8, 3, 20, 3),
(40.0, 5, 4, 20, 3),
(50.0, 2, 5, 20, 3),
(0.0, 15, 6, 20, 3),
(18.0, 12, 1, 20, 25), -- Straight Arm Pulldown
(20.3, 12, 2, 20, 25),
(20.3, 12, 3, 20, 25),
(79.0, 15, 1, 20, 24), -- Seated Row Machine
(100.0, 10, 2, 20, 24),
(127.0, 4, 3, 20, 24),
(22.0, 10, 1, 20, 26), -- Hammer Curl
(24.0, 10, 2, 20, 26),
(26.0, 8, 3, 20, 26),
(50.0, 12, 1, 20, 28), -- Machine Preacher Curl
(59.0, 10, 2, 20, 28),
(59.0, 10, 3, 20, 28),
(30.0, 8, 1, 20, 27); -- Preacher Curl

-- 24. Push Day avec le brow
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(60.0, 15, 1, 24, 1), -- Bench Press
(80.0, 12, 2, 24, 1),
(100.0, 8, 3, 24, 1),
(120.0, 2, 4, 24, 1),
(130.0, 1, 5, 24, 1),
(36.0, 10, 1, 24, 2), -- Incline Dumbbell Press
(36.0, 10, 2, 24, 2),
(36.0, 10, 3, 24, 2),
(60.0, 15, 1, 24, 12), -- Incline Smith Press
(70.0, 15, 2, 24, 12),
(80.0, 12, 3, 24, 12),
(8.0, 15, 1, 24, 14), -- Dumbbell Fly
(10.0, 15, 2, 24, 14),
(10.0, 15, 3, 24, 14),
(8.0, 15, 1, 24, 18), -- Seated Lateral Raise
(8.0, 15, 2, 24, 18),
(10.0, 15, 3, 24, 18),
(0.0, 15, 1, 24, 15), -- Triceps Dips
(0.0, 15, 2, 24, 15),
(0.0, 15, 3, 24, 15);

-- 26. Squats/Mollets
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(60.0, 12, 1, 26, 7), -- Squat
(100.0, 3, 2, 26, 7),
(120.0, 2, 3, 26, 7),
(120.0, 2, 4, 26, 7),
(40.0, 10, 1, 26, 30), -- Hack Squat
(60.0, 10, 2, 26, 30),
(80.0, 8, 3, 26, 30),
(80.0, 20, 1, 26, 10), -- Calf Raise
(100.0, 20, 2, 26, 10),
(100.0, 20, 3, 26, 10);

-- 29. Pull Day
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(0.0, 20, 1, 29, 3), -- Pull Up
(20.0, 12, 2, 29, 3),
(30.0, 8, 3, 29, 3),
(40.0, 5, 4, 29, 3),
(50.0, 1, 5, 29, 3),
(0.0, 15, 6, 29, 3),
(79.0, 15, 1, 29, 24), -- Seated Row Machine
(93.0, 12, 2, 29, 24),
(120.0, 5, 3, 29, 24),
(50.0, 12, 1, 29, 28), -- Machine Preacher Curl
(59.0, 12, 2, 29, 28),
(59.0, 12, 3, 29, 28),
(20.0, 10, 1, 29, 26), -- Hammer Curl
(22.0, 10, 2, 29, 26),
(20.0, 10, 3, 29, 26),
(17.0, 12, 1, 29, 25), -- Straight Arm Pulldown
(17.0, 12, 2, 29, 25),
(17.0, 12, 3, 29, 25),
(21.6, 15, 1, 29, 29), -- Rope Cable Curl
(23.8, 12, 2, 29, 29),
(26.1, 12, 3, 29, 29);

-- 33. Épaules
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(12.0, 20, 1, 33, 17), -- Lateral Raise
(12.0, 20, 2, 33, 17),
(12.0, 20, 3, 33, 17),
(4.5, 15, 1, 33, 19), -- Cable Lateral Raise
(4.5, 15, 2, 33, 19),
(4.5, 15, 3, 33, 19),
(26.0, 15, 1, 33, 20), -- Dumbbell Shoulder Press
(28.0, 12, 2, 33, 20),
(30.0, 8, 3, 33, 20),
(60.0, 15, 1, 33, 21), -- Smith Shoulder Press
(70.0, 15, 2, 33, 21),
(80.0, 12, 3, 33, 21),
(90.0, 4, 4, 33, 21),
(36.0, 12, 1, 33, 22), -- Dumbbell Shrug
(38.0, 12, 2, 33, 22),
(40.0, 8, 3, 33, 22),
(52.0, 12, 1, 33, 23), -- Reverse Fly Machine
(52.0, 12, 2, 33, 23),
(52.0, 12, 3, 33, 23);

-- 35. Push Day
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(60.0, 15, 1, 35, 1), -- Bench Press
(80.0, 12, 2, 35, 1),
(100.0, 5, 3, 35, 1),
(120.0, 1, 4, 35, 1),
(60.0, 15, 1, 35, 12), -- Incline Smith Press
(80.0, 12, 2, 35, 12),
(90.0, 8, 3, 35, 12),
(0.0, 20, 1, 35, 15), -- Triceps Dips
(0.0, 20, 2, 35, 15),
(0.0, 15, 3, 35, 15),
(20.3, 15, 1, 35, 6), -- Triceps Extension
(22.5, 12, 2, 35, 6),
(23.8, 12, 3, 35, 6),
(12.0, 20, 1, 35, 17), -- Lateral Raise
(14.0, 15, 2, 35, 17),
(14.0, 15, 3, 35, 17);

-- 38. Squats dos
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(60.0, 12, 1, 38, 7), -- Squat
(100.0, 5, 2, 38, 7),
(120.0, 1, 3, 38, 7),
(140.0, 1, 4, 38, 7),
(40.0, 12, 1, 38, 30), -- Hack Squat
(60.0, 10, 2, 38, 30),
(60.0, 10, 3, 38, 30),
(0.0, 15, 1, 38, 3), -- Pull Up
(0.0, 15, 2, 38, 3),
(0.0, 15, 3, 38, 3),
(0.0, 10, 4, 38, 3),
(79.0, 12, 1, 38, 24), -- Seated Row Machine
(100.0, 10, 2, 38, 24),
(134.0, 4, 3, 38, 24),
(32.0, 15, 1, 38, 25), -- Straight Arm Pulldown
(41.0, 12, 2, 38, 25),
(50.0, 10, 3, 38, 25);

-- 42. Épaules
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(12.0, 20, 1, 42, 17), -- Lateral Raise
(14.0, 20, 2, 42, 17),
(18.0, 12, 3, 42, 17),
(20.0, 8, 4, 42, 17),
(32.0, 8, 1, 42, 20), -- Dumbbell Shoulder Press
(32.0, 8, 2, 42, 20),
(32.0, 8, 3, 42, 20),
(60.0, 15, 1, 42, 21), -- Smith Shoulder Press
(70.0, 12, 2, 42, 21),
(80.0, 8, 3, 42, 21),
(4.5, 15, 1, 42, 19), -- Cable Lateral Raise
(4.5, 15, 2, 42, 19),
(6.8, 12, 3, 42, 19),
(66.0, 15, 1, 42, 23), -- Reverse Fly Machine
(73.0, 12, 2, 42, 23),
(79.0, 10, 3, 42, 23),
(36.0, 12, 1, 42, 22), -- Dumbbell Shrug
(36.0, 12, 2, 42, 22),
(36.0, 12, 3, 42, 22);

-- 44. Push Day
INSERT INTO workout_set (weight, reps, order_index, session_id, exercise_id) VALUES
(60.0, 15, 1, 44, 1), -- Bench Press
(80.0, 12, 2, 44, 1),
(100.0, 8, 3, 44, 1),
(120.0, 1, 4, 44, 1),
(120.0, 1, 5, 44, 1),
(79.0, 12, 1, 44, 13), -- Machine Fly
(86.0, 12, 2, 44, 13),
(93.0, 8, 3, 44, 13),
(100.0, 5, 4, 44, 13),
(20.3, 12, 1, 44, 6), -- Triceps Extension
(20.3, 12, 2, 44, 6),
(22.5, 12, 3, 44, 6),
(0.0, 15, 1, 44, 15), -- Triceps Dips
(0.0, 15, 2, 44, 15),
(0.0, 15, 3, 44, 15),
(0.0, 15, 4, 44, 15),
(14.0, 20, 1, 44, 17), -- Lateral Raise
(16.0, 20, 2, 44, 17),
(18.0, 15, 3, 44, 17);
