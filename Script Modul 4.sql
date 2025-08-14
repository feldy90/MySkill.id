-- 0. Import CSV file
--CREATE DATABASE umkm;

-- Import CSV
-- Mengecek apakah data sudah berhasil diimport
SELECT
    *
FROM
    umkm_jabar;

-- 1. Tunjukan data umkm di Kota Bandung!
SELECT
    *
FROM
    umkm_jabar
WHERE
    nama_kabupaten_kota = 'KOTA BANDUNG';

-- 2. Tunjukan data umkm dari tahun 2019 dan disusun berdasarkan kategori_usaha!
SELECT
    *
FROM
    umkm_jabar
WHERE
    tahun >= 2019
ORDER BY
    kategori_usaha;

-- 2.1 Menambah limit row sampai 1000
SELECT
    *
FROM
    umkm_jabar
WHERE
    tahun >= 2019
ORDER BY
    kategori_usaha
LIMIT
    1000;

-- 3. Kategori_usaha apa saja yang tersedia di dalam dataset?
SELECT
    DISTINCT kategori_usaha
FROM
    umkm_jabar;

-- Advanced WHERE command
-- 4. Tunjukkan seluruh data hanya kategori_usaha FASHION dan MAKANAN
SELECT
    *
FROM
    umkm_jabar
WHERE
    kategori_usaha IN("FASHION", "MAKANAN")
ORDER BY
    kategori_usaha;

-- 5. Tunjukkan seluruh data dengan kategori usaha FASHION di Kabupaten Karawang dari tahun 2017 hingga 2021!
SELECT
    *
FROM
    umkm_jabar
WHERE
    nama_kabupaten_kota = "KABUPATEN KARAWANG"
    AND kategori_usaha = "FASHION"
ORDER BY
    tahun ASC;

-- 6. Tunjukkan kabupaten/kota yang memiliki usaha Kuliner atau FASHION!
SELECT
    nama_kabupaten_kota,
    kategori_usaha,
    jumlah_umkm,
    satuan,
    tahun
FROM
    umkm_jabar
WHERE
    kategori_usaha = "KULINER"
    OR kategori_usaha = "FASHION";

-- 7. Tunjukkan seluruh data selain kategori usaha kuliner, makanan dan minuman!
SELECT
    *
FROM
    umkm_jabar
WHERE
    kategori_usaha NOT IN ("KULINER", "MAKANAN", "MINUMAN");

-- 8. Apakah terdapat id yang memiliki jumlah_umkm yang tidak diketahui (NULL)?
SELECT
    *
FROM
    umkm_jabar
WHERE
    jumlah_umkm IS NULL;

-- 9. Dari tahun 2018 s.d. 2020, bagaimana tren jumlah umkm di Kabupaten Tasikmalaya untuk kategori usaha Batik? 
SELECT
    *
FROM
    umkm_jabar
WHERE
    nama_kabupaten_kota = "Kabupaten Tasikmalaya"
    AND kategori_usaha = "BATIK"
    AND tahun BETWEEN 2018
    AND 2020
ORDER BY
    jumlah_umkm ASC;

-- 10. Di antara Kota Bandung, Kabupaten Bandung dan Kabupaten Bandung Barat, di manakah umkm kuliner terpusat pada tahun 2021?
SELECT
    *
FROM
    umkm_jabar
WHERE
    nama_kabupaten_kota LIKE "%bandung%"
    AND kategori_usaha = "KULINER"
    AND tahun = 2021
ORDER BY
    jumlah_umkm DESC;

-- 11. Kabupaten/Kota mana saja yang memiliki angka 7 pada digit ke 3 kode tersebut?
SELECT
    kode_kabupaten_kota,
    nama_kabupaten_kota
FROM
    umkm_jabar
WHERE
    kode_kabupaten_kota LIKE "__7%";

SELECT
    DISTINCT kode_kabupaten_kota,
    nama_kabupaten_kota
FROM
    umkm_jabar
WHERE
    kode_kabupaten_kota LIKE "__7%";