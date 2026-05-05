CREATE DATABASE academic_target;

CREATE TABLE prodi (
    id_prodi SERIAL PRIMARY KEY,
    nama_prodi VARCHAR(100) NOT NULL
);

CREATE TABLE mahasiswa (
    nim VARCHAR(15) PRIMARY KEY,
    nama_mahasiswa VARCHAR(100) NOT NULL,
    jk CHAR(1),
    tanggal_lahir DATE,
    id_prodi INT,
    angkatan INT,
    CONSTRAINT fk_prodi FOREIGN KEY (id_prodi) REFERENCES prodi(id_prodi)
);

CREATE TABLE mata_kuliah (
    id_mk SERIAL PRIMARY KEY,
    kode_mk VARCHAR(10) UNIQUE,
    nama_mk VARCHAR(100),
    sks INT
);

CREATE TABLE krs (
    id_krs SERIAL PRIMARY KEY,
    nim VARCHAR(15),
    id_mk INT,
    semester INT,
    nilai VARCHAR(2),
    CONSTRAINT fk_mahasiswa FOREIGN KEY (nim) REFERENCES mahasiswa(nim),
    CONSTRAINT fk_mk FOREIGN KEY (id_mk) REFERENCES mata_kuliah(id_mk)
);