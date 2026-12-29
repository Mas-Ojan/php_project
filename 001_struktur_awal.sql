CREATE TABLE IF NOT EXISTS kelas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS siswa (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nis VARCHAR(20) NOT NULL UNIQUE,
    nama VARCHAR(100) NOT NULL,
    kelas_id INT NOT NULL,
    FOREIGN KEY (kelas_id) REFERENCES kelas(id)
);

CREATE TABLE IF NOT EXISTS mapel (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS nilai (
    siswa_id INT NOT NULL,
    mapel_id INT NOT NULL,
    semester TINYINT NOT NULL,
    tahun_ajaran CHAR(9) NOT NULL,
    tugas TINYINT UNSIGNED NULL,
    uts TINYINT UNSIGNED NULL,
    uas TINYINT UNSIGNED NULL,
    PRIMARY KEY (siswa_id, mapel_id, semester, tahun_ajaran),
    FOREIGN KEY (siswa_id) REFERENCES siswa(id),
    FOREIGN KEY (mapel_id) REFERENCES mapel(id)
);


CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    username VARCHAR(30) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin','guru') NOT NULL DEFAULT 'guru'
);


CREATE TABLE IF NOT EXISTS catatan_rapor (
    siswa_id INT NOT NULL,
    semester TINYINT NOT NULL,
    tahun_ajaran CHAR(9) NOT NULL,
    sakit SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    izin SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    alpa SMALLINT UNSIGNED NOT NULL DEFAULT 0,
    catatan VARCHAR(500) NOT NULL DEFAULT '',
    PRIMARY KEY (siswa_id, semester, tahun_ajaran),
    FOREIGN KEY (siswa_id) REFERENCES siswa(id) ON DELETE CASCADE
);


-- Satu kelas punya satu wali
CREATE TABLE IF NOT EXISTS wali_kelas (
    kelas_id INT PRIMARY KEY,
    guru_id INT NOT NULL,
    FOREIGN KEY (kelas_id) REFERENCES kelas(id),
    FOREIGN KEY (guru_id) REFERENCES users(id)
);

-- Satu mapel di satu kelas diajar satu guru
CREATE TABLE IF NOT EXISTS pengajar (
    kelas_id INT NOT NULL,
    mapel_id INT NOT NULL,
    guru_id INT NOT NULL,
    PRIMARY KEY (kelas_id, mapel_id),
    FOREIGN KEY (kelas_id) REFERENCES kelas(id),
    FOREIGN KEY (mapel_id) REFERENCES mapel(id),
    FOREIGN KEY (guru_id) REFERENCES users(id)
);


CREATE TABLE IF NOT EXISTS login_gagal (
    username VARCHAR(30) PRIMARY KEY,
    jumlah INT NOT NULL,
    terakhir DATETIME NOT NULL
);

