SELECT
    *
FROM
    ds.studentsperformance;

-- Jawaban 1
SELECT
    count(*)
FROM
    ds.studentsperformance;

-- 1000 rows
-- Jawaban 2.a.
SELECT
    gender,
    AVG(reading_score) AS avg_reading_score
FROM
    ds.studentsperformance
GROUP BY
    gender;

-- Jawaban 2.b.
SELECT
    parental_level_of_education,
    MAX(math_score),
    MIN(math_score)
FROM
    ds.studentsperformance
GROUP BY
    parental_level_of_education
ORDER BY
    parental_level_of_education;

-- Jawaban 3.
SELECT
    gender,
    test_preparation_course,
    AVG(math_score),
    AVG(reading_score),
    AVG(writing_score)
FROM
    ds.studentsperformance
WHERE
    gender = 'female'
    AND test_preparation_course = 'completed';

-- Jawaban 4
SELECT
    AVG(writing_score) AS avg_writing_score
FROM
    ds.studentsperformance
WHERE
    parental_level_of_education LIKE '%high school%';

-- Jawaban 5
SELECT
    gender,
    race_or_ethnicity,
    test_preparation_course,
    AVG(math_score) AS avg_math_score,
    AVG(reading_score) AS avg_reading_score,
    AVG(writing_score) AS avg_writing_score
FROM
    ds.studentsperformance
GROUP BY
    gender,
    race_or_ethnicity,
    test_preparation_course
ORDER BY
    gender,
    race_or_ethnicity,
    test_preparation_course;

-- Jawaban 6
SELECT
    gender,
    race_or_ethnicity,
    test_preparation_course,
    AVG(math_score) AS avg_math_score,
    AVG(reading_score) AS avg_reading_score,
    AVG(writing_score) AS avg_writing_score
FROM
    ds.studentsperformance
GROUP BY
    gender,
    race_or_ethnicity,
    test_preparation_course
HAVING
    avg_math_score > 70
ORDER BY
    gender,
    race_or_ethnicity,
    test_preparation_course;