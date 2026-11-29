
-- Seluruh perubahan pada latihan ini dibatalkan agar dapat diulang.
BEGIN;

-- CREATE: menambahkan pengguna latihan.
INSERT INTO pengguna (nama_lengkap, email, peran)
VALUES ('Pengguna Latihan', 'latihan@example.test', 'pembeli')
RETURNING id, nama_lengkap, email, peran;

-- READ: membaca data pengguna latihan.
SELECT id, nama_lengkap, email, aktif
FROM pengguna
WHERE email = 'latihan@example.test';

-- UPDATE: mengubah nama dan status pengguna.
UPDATE pengguna
SET nama_lengkap = 'Pengguna Latihan Diperbarui',
    aktif = FALSE
WHERE email = 'latihan@example.test'
RETURNING id, nama_lengkap, aktif;

-- DELETE: menghapus pengguna latihan.
DELETE FROM pengguna
WHERE email = 'latihan@example.test'
RETURNING id, email;

-- Membatalkan seluruh perubahan di atas.
ROLLBACK;

-- Memastikan pengguna latihan tidak tersimpan.
SELECT COUNT(*) AS jumlah_baris_latihan
FROM pengguna
WHERE email = 'latihan@example.test';
