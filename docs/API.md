
# Dokumentasi SisaBaik REST API

## 1. Informasi Umum

SisaBaik API merupakan REST API yang menggunakan Node.js, Express.js, dan PostgreSQL.

Alamat server lokal:

`http://127.0.0.1:3000`

Format pertukaran data menggunakan JSON.

## 2. Endpoint Health Check

### GET /api/health

Memeriksa kondisi server dan koneksi database.

Respons berhasil: HTTP 200.

## 3. Endpoint Penawaran

### GET /api/penawaran

Mengambil daftar penawaran.

Parameter query:
- `page`: Nomor halaman.
- `limit`: Jumlah data per halaman.
- `q`: Kata kunci pencarian.
- `kategori`: Filter kategori.
- `status`: Filter status.
- `tersedia`: Filter ketersediaan stok.

### GET /api/penawaran/:id

Mengambil detail penawaran berdasarkan ID.

### POST /api/penawaran

Membuat penawaran baru.

Contoh request:

```json
{
  "penyediaId": "1",
  "nama": "Roti Layak Konsumsi",
  "kategori": "roti",
  "hargaNormal": 10000,
  "hargaPenawaran": 5000,
  "stok": 5,
  "satuan": "paket",
  "status": "aktif",
  "berakhirPada": "2027-01-01T10:00:00.000Z"
}
```

Respons berhasil: HTTP 201.

### PUT /api/penawaran/:id

Memperbarui data penawaran berdasarkan ID.

### DELETE /api/penawaran/:id

Menghapus penawaran jika tidak memiliki riwayat pesanan.

Respons berhasil: HTTP 204.

## 4. Endpoint Pesanan

### GET /api/pesanan

Mengambil daftar pesanan dengan dukungan pagination.

### GET /api/pesanan/:id

Mengambil detail pesanan berdasarkan ID.

### POST /api/pesanan

Membuat pesanan baru.

Contoh request:

```json
{
  "emailPembeli": "siti.pembeli@example.test",
  "items": [
    {
      "penawaranId": "1",
      "kuantitas": 1
    }
  ]
}
```

Respons berhasil: HTTP 201.

## 5. Format Respons

Respons berhasil menggunakan format:

```json
{
  "success": true,
  "data": {}
}
```

Respons gagal menggunakan format:

```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "Pesan kesalahan."
  }
}
```

## 6. Kode Status HTTP

| Kode | Keterangan |
|---|---|
| 200 | Permintaan berhasil |
| 201 | Data berhasil dibuat |
| 204 | Data berhasil dihapus |
| 400 | Input tidak valid |
| 404 | Data atau route tidak ditemukan |
| 409 | Konflik data atau transaksi |
| 413 | Payload terlalu besar |
| 415 | Content-Type tidak sesuai |
| 500 | Kesalahan internal server |
| 503 | Database tidak tersedia |

## 7. Catatan

API ini digunakan untuk lingkungan pengembangan lokal dan belum dikonfigurasi untuk akses publik atau autentikasi pengguna.
```

Setelah ditempel, tekan **Ctrl + S**.

Ketik **sudah** jika selesai.