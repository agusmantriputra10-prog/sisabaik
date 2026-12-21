
# Hasil Uji Chapter 7 – SisaBaik API

## 1. Informasi Pengujian

- Proyek: SisaBaik API
- Modul: Chapter 7 – Membangun REST API
- Database: PostgreSQL
- Lingkungan pengujian: Lokal (127.0.0.1:3000)

## 2. Hasil Pengujian API

| No. | Skenario Pengujian | Hasil | Status |
| :-- | :-- | :-- | :-- |
| 1 | GET /api/health | HTTP 200 | PASS |
| 2 | Page tidak valid | HTTP 400 | PASS |
| 3 | Limit melebihi batas | HTTP 400 | PASS |
| 4 | Parameter q ganda | HTTP 400 | PASS |
| 5 | ID bukan angka | HTTP 400 | PASS |
| 6 | ID terlalu besar | HTTP 404 | PASS |
| 7 | POST penawaran tidak valid | HTTP 400 | PASS |
| 8 | POST penawaran valid | HTTP 201 | PASS |
| 9 | PUT penawaran lengkap | HTTP 200 | PASS |
| 10 | PUT penawaran tidak lengkap | HTTP 400 | PASS |
| 11 | Pencarian penawaran | HTTP 200 | PASS |
| 12 | Filter gabungan | HTTP 200 | PASS |
| 13 | Halaman di luar hasil | HTTP 200 | PASS |
| 14 | Percobaan SQL Injection | HTTP 200 | PASS |
| 15 | DELETE penawaran tanpa riwayat | HTTP 204 | PASS |
| 16 | GET setelah DELETE | HTTP 404 | PASS |
| 17 | POST penawaran untuk pengujian pesanan | HTTP 201 | PASS |
| 18 | POST penawaran untuk pengujian pesanan | HTTP 201 | PASS |
| 19 | GET daftar pesanan | HTTP 200 | PASS |
| 20 | Pesanan lintas penyedia | HTTP 409 | PASS |
| 21 | Pesanan dengan stok tidak cukup | HTTP 409 | PASS |
| 22 | GET daftar pesanan | HTTP 200 | PASS |
| 23 | GET detail penawaran | HTTP 200 | PASS |
| 24 | POST pesanan valid | HTTP 201 | PASS |
| 25 | GET daftar pesanan | HTTP 200 | PASS |
| 26 | DELETE penawaran dengan riwayat pesanan | HTTP 409 | PASS |
| 27 | GET penawaran setelah penolakan DELETE | HTTP 200 | PASS |
| 28 | PUT penawaran | HTTP 200 | PASS |
| 29 | GET detail pesanan | HTTP 200 | PASS |
| 30 | DELETE penawaran tanpa riwayat | HTTP 204 | PASS |

## 3. Pengujian Keamanan dan Validasi

| No. | Skenario | Hasil | Status |
|---|---|---|---|
| 1 | JSON tidak valid | HTTP 400 | PASS |
| 2 | Content-Type salah | HTTP 415 | PASS |
| 3 | Payload melebihi 20 KB | HTTP 413 | PASS |

## 4. Pengujian Database

Pemeriksaan dilakukan menggunakan pgAdmin 4.

Hasil pemeriksaan:
- Data penawaran tersimpan di PostgreSQL.
- Data pesanan tersimpan di PostgreSQL.
- Detail pesanan tersimpan dengan benar.
- Harga penawaran saat transaksi tersimpan sebagai snapshot.
- Total transaksi tercatat sebesar Rp10.000.
- Nilai stok terselamatkan tercatat sebesar Rp20.000.
- Stok penawaran berubah menjadi 0 setelah pesanan berhasil.

## 5. Pengujian Konkurensi

Pengujian dilakukan menggunakan dua permintaan pesanan secara bersamaan terhadap penawaran dengan stok satu.

Hasil:
- Satu permintaan berhasil dengan HTTP 201.
- Satu permintaan ditolak dengan HTTP 409.
- Stok akhir tetap 0.
- Tidak terjadi pengambilan stok ganda.

Output terminal:

PASS: satu berhasil, satu ditolak; stok akhir 0.

## 6. Kesimpulan

Berdasarkan pengujian yang telah dilakukan, endpoint API, validasi input, transaksi database, dan pengendalian konkurensi berjalan sesuai hasil yang diharapkan.


## 7. Pengujian Persistensi Setelah Restart

Pengujian dilakukan dengan menghentikan server dan menjalankannya kembali.

Hasil:
- Server berhasil dijalankan kembali.
- Pesanan ID 4 tetap dapat diakses.
- Detail pesanan tetap tersimpan.
- Harga snapshot tetap Rp5.000.
- Total transaksi tetap Rp10.000.

Kesimpulan: Data tetap tersimpan setelah server restart.

Status: PASS.

## 8. Refleksi Pengujian

Selama proses pengembangan dan pengujian, ditemukan beberapa kendala:

1. Pengujian API sempat mengalami kegagalan koneksi (fetch failed) karena server sedang melakukan restart otomatis setelah perubahan kode.
2. Pengujian ulang dilakukan setelah server berjalan stabil dan seluruh skenario pengujian berhasil.
3. Pengujian konkurensi memastikan bahwa dua permintaan pesanan secara bersamaan tidak menyebabkan pengambilan stok ganda.

Kesimpulan: Kendala berhasil ditangani dan pengujian ulang menunjukkan hasil sesuai yang diharapkan.