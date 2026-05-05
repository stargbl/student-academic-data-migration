USE academic_source;

INSERT INTO prodi (nama_prodi) VALUES
('Teknik Informatika'),
('Sistem Informasi'),
('Teknik Industri');

INSERT INTO mata_kuliah (kode_mk, nama_mk, sks) VALUES
('IF101', 'Algoritma Pemrograman', 3),
('SI102', 'Basis Data', 3),
('TI103', 'Statistika', 2);

INSERT INTO mahasiswa (nim, nama_mahasiswa, jk, tanggal_lahir, id_prodi, angkatan) VALUES
('220441100001', 'Ahmad Fauzi', 'L', '2004-01-12', 1, 2022),
('220441100002', 'Siti Aisyah', 'P', '2004-03-20', 2, 2022),
('220441100003', 'Rizky Pratama', 'L', '2003-11-01', 1, 2022);

INSERT INTO krs (nim, id_mk, semester, nilai) VALUES
('220441100001', 1, 1, 'A'),
('220441100001', 2, 1, 'B'),
('220441100002', 2, 1, 'A'),
('220441100003', 1, 1, 'B');