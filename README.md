
# SisaBaik

SisaBaik adalah aplikasi yang dirancang untuk membantu penyedia memulihkan nilai stok makanan berlebih melalui penjualan dengan harga khusus atau penyaluran. Aplikasi ini juga membantu masyarakat memperoleh makanan yang lebih terjangkau sekaligus mengurangi limbah pangan.

## Teknologi yang Digunakan

- HTML5
- CSS3
- JavaScript
- Node.js
- Express.js
- PostgreSQL

## Capaian Chapter 3

- Menerapkan semantic HTML dan formulir aksesibel.
- Menerapkan CSS cascade, box model, dan custom properties.
- Menggunakan Flexbox dan Grid.
- Membangun layout responsif dengan pendekatan mobile-first.
- Memeriksa kontras, fokus keyboard, dan reflow.

## Capaian Chapter 7

- Membangun REST API menggunakan Express.js.
- Mengintegrasikan PostgreSQL menggunakan package pg.
- Menerapkan pola repository, controller, dan service.
- Menerapkan validasi input dan penanganan error terpusat.
- Menggunakan transaksi database untuk proses pemesanan.
- Menerapkan penguncian baris untuk mencegah pengambilan stok ganda.
- Menerapkan pagination, pencarian, dan filter.
- Menguji endpoint API, persistensi data, dan konkurensi.

## Struktur Proyek

- `src/`: kode utama backend.
- `src/db/`: konfigurasi koneksi dan transaksi database.
- `src/repositories/`: akses data PostgreSQL.
- `src/controllers/`: pengendali request API.
- `src/services/`: logika bisnis.
- `src/routes/`: definisi endpoint API.
- `src/middleware/`: middleware aplikasi.
- `public/`: halaman frontend.
- `scripts/`: skrip pengujian dan pemeriksaan.
- `docs/`: dokumentasi API dan hasil pengujian.

## Menjalankan Proyek

Pastikan Node.js dan PostgreSQL sudah terpasang.

Instal dependensi:

```bash
npm install
```

Siapkan konfigurasi database pada file `.env` sesuai lingkungan lokal.

Jalankan server pengembangan:

```bash
npm run dev
```

Server berjalan pada:

`http://127.0.0.1:3000`

## Pengujian

Jalankan pengujian API:

```bash
npm run api:test
```

Jalankan pemeriksaan koneksi database:

```bash
npm run db:check
```

Dokumentasi endpoint tersedia pada `docs/API.md`.

Hasil pengujian tersedia pada `docs/hasil-uji-chapter7.md`.

## Catatan

Aplikasi ini masih digunakan dalam lingkungan pengembangan lokal dan belum dikonfigurasi untuk akses publik atau autentikasi pengguna.
