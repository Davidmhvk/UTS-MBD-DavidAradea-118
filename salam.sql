CREATE SCHEMA IF NOT EXISTS SALAM;
SET search_path TO SALAM;

CREATE TABLE mahasiswas (
    id_mahasiswa SERIAL PRIMARY KEY,           -- Primary Key
    nama VARCHAR(100) NOT NULL,
    nim VARCHAR(15) UNIQUE,                    -- Unique Constraint
    email VARCHAR(100) UNIQUE,                 -- Unique Constraint
    umur INT CHECK (umur >= 17),               -- Check Constraint
    jurusan VARCHAR(50) DEFAULT 'Informatika'
);

--  Tambahkan data valid
INSERT INTO mahasiswas (nama, nim, email, umur, jurusan)
VALUES 
('David Aradea', '1237050118', 'david@example.com', 20, 'Informatika');

--  Uji constraint UNIQUE (akan error karena email duplikat)
INSERT INTO mahasiswas (nama, nim, email, umur, jurusan)
VALUES 
('Acep Lesmana', '1237050200', 'david@example.com', 21, 'Sistem Informasi');

--  Uji constraint CHECK (akan error karena umur < 17)
INSERT INTO mahasiswas (nama, nim, email, umur, jurusan)
VALUES 
('Permata Imaningsun', '1237050201', 'reza@example.com', 16, 'Teknik Komputer');
