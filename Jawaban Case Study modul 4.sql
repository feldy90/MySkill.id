-- Create database baru
CREATE DATABASE ds;

-- Import StudentsPerformance.csv ke database ds

-- Studi Kasus
-- Pertanyaan 
-- 1. Bagaimana query untuk mendapatkan seluruh data dari tabel?
SELECT * FROM studentsperformance;
-- 2. Ada grup race/ethnicity apa saja pada dataset tersebut?
SELECT distinct race_or_ethnicity from studentsperformance order by race_or_ethnicity;
-- 3. Orang dengan grup apa yang memiliki nilai math sama dengan 0?
SELECT * from studentsperformance where math_score = 0; 
-- 4. Berapa nilai writing terkecil orang yang memiliki orangtua dengan tingkat pendidikan associate's degree?
SELECT * from studentsperformance where parental_level_of_education = "associate's degree" order by writing_score ASC limit 1;
-- 5. Jika nilai writing terendah orang di grup A dijumlahkan dengan nilai terendah orang di grup B, maka hasilnya adalah..
Select writing_score score_A from studentsperformance where race_or_ethnicity = "group A" order by writing_score ASC limit 1; -- score writing terendah di group A adalah 19
Select writing_score score_B from studentsperformance where race_or_ethnicity = "group B" order by writing_score ASC limit 1; -- score writing terendah di group B adalah 15
-- maka jika dijumlahkan menjadi 19+15 = 34
-- 6. Berapa orang yang memiliki nilai math kurang dari 65 namun memiliki nilai writing lebih besar dari 80?
select * from studentsperformance where math_score < 65 and writing_score > 80 order by writing_score;   -- ada 3 orang yang memiliki nilai math < 65 dan writing > 80
-- 7. Jika data di-filter dengan nilai reading lebih besar dari 10 namun kurang dari 25, tingkat pendidikan orang tua apa saja yang termasuk ke dalam data tersebut?
select distinct parental_level_of_education, reading_score from studentsperformance where reading_score > 10 and reading_score < 25 order by reading_score ASC; -- jawabannya adalah some high school, some college, dan high school.
-- 8. Perhatikan query A dan query B berikut 

-- Query A

Select * from studentsperformance where parental_level_of_education like '%high%' 
and race_or_ethnicity not in ('group A','group B') and reading_score < 35;

-- Query B
SELECT * from ds.studentsperformance where parental_level_of_education LIKE 'high%'
and race_or_ethnicity not in ('group A', 'group B') and reading_score < 35;

-- Jika kedua query dijalankan, apa perbedaan output antara query A dan B?  
-- Dapatkah anda menjelaskan penyebab perbedaannya? 
-- jawabannya adalah untuk query A menggunakan like '%high%' yang menghasilkan output semua record yang value field parental_level_of_educationnya mengandung kata 'high' didalamnya (high school dan some highschool). 
-- sedangkan untuk query B menggunakan like 'high%' yang menghasilkan output semua record yang value field parental_level_of_educationnya dimulai dengan kata 'high' saja (hanya high school saja).