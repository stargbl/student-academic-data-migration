# Student Academic Data Migration: MySQL to PostgreSQL

## Deskripsi Project
Project ini merupakan simulasi migrasi data akademik dari database MySQL ke PostgreSQL menggunakan Python. Proses migrasi dilakukan secara otomatis dengan mempertahankan relasi antar tabel serta memvalidasi jumlah data setelah proses migrasi selesai.

## Tujuan
- Memindahkan data dari MySQL ke PostgreSQL
- Memastikan struktur tabel target sesuai dengan database sumber
- Menjaga integritas data selama proses migrasi
- Melakukan validasi hasil migrasi secara otomatis

## Tools yang Digunakan
- MySQL
- PostgreSQL
- Python
- mysql-connector-python
- psycopg2
- VS Code
- pgAdmin
- MySQL Workbench
- Laragon

## Struktur Tabel
Tabel yang digunakan dalam project:
- prodi
- mata_kuliah
- mahasiswa
- krs

## Alur Pengerjaan
1. Membuat database sumber di MySQL
2. Membuat database target di PostgreSQL
3. Membuat struktur tabel target
4. Menulis script Python untuk migrasi data
5. Menjalankan migrasi secara berurutan berdasarkan foreign key
6. Melakukan validasi jumlah data antara MySQL dan PostgreSQL

## Hasil
- Migrasi tabel prodi berhasil
- Migrasi tabel mata_kuliah berhasil
- Migrasi tabel mahasiswa berhasil
- Migrasi tabel krs berhasil
- Validasi jumlah data menunjukkan hasil sesuai antara database sumber dan target

## Fitur Utama
- Automasi migrasi data multi-tabel
- Penanganan urutan migrasi berdasarkan relasi tabel
- Validasi otomatis hasil migrasi
- Simulasi proses data migration sederhana

## Pengembangan Selanjutnya
- Menambahkan data cleaning sebelum migrasi
- Menambahkan logging hasil migrasi ke file
- Menambahkan export laporan hasil migrasi