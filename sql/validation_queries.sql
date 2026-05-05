-- Cek isi data
SELECT * FROM prodi;
SELECT * FROM mata_kuliah;
SELECT * FROM mahasiswa;
SELECT * FROM krs;

-- Cek jumlah data
SELECT COUNT(*) AS total_prodi FROM prodi;
SELECT COUNT(*) AS total_mata_kuliah FROM mata_kuliah;
SELECT COUNT(*) AS total_mahasiswa FROM mahasiswa;
SELECT COUNT(*) AS total_krs FROM krs;

-- Reset data target PostgreSQL jika ingin test ulang migrasi
TRUNCATE TABLE krs, mahasiswa, mata_kuliah, prodi RESTART IDENTITY CASCADE;