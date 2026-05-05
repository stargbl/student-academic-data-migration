CREATE DATABASE academic_source;
USE academic_source;

CREATE TABLE prodi (
    id_prodi INT AUTO_INCREMENT PRIMARY KEY,
    nama_prodi VARCHAR(100) NOT NULL
);

CREATE TABLE mahasiswa (
    nim VARCHAR(15) PRIMARY KEY,
    nama_mahasiswa VARCHAR(100) NOT NULL,
    jk ENUM('L', 'P'),
    tanggal_lahir DATE,
    id_prodi INT,
    angkatan INT,
    FOREIGN KEY (id_prodi) REFERENCES prodi(id_prodi)
);

CREATE TABLE mata_kuliah (
    id_mk INT AUTO_INCREMENT PRIMARY KEY,
    kode_mk VARCHAR(10) UNIQUE,
    nama_mk VARCHAR(100),
    sks INT
);

CREATE TABLE krs (
    id_krs INT AUTO_INCREMENT PRIMARY KEY,
    nim VARCHAR(15),
    id_mk INT,
    semester INT,
    nilai VARCHAR(2),
    FOREIGN KEY (nim) REFERENCES mahasiswa(nim),
    FOREIGN KEY (id_mk) REFERENCES mata_kuliah(id_mk)
);