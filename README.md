# Roadmap Belajar Pawn (SA-MP / open.mp)

Selamat datang di handbook belajar **Pawn** berbahasa Indonesia. Materi disusun berurutan dari persiapan compiler sampai mini gamemode. Contoh `.pwn` ditujukan untuk latihan; pastikan include, compiler, server, dan plugin berasal dari paket yang kompatibel.

## Cara memakai materi
- Ikuti folder dari nomor terkecil ke terbesar.
- Baca file `.txt`, lalu compile dan coba file latihan `.pwn` yang disebutkan.
- Jika compile gagal, mulai dari pesan error pertama dan cocokkan signature native dengan include yang digunakan.
- Perubahan source baru berlaku setelah compile ulang dan server memuat file `.amx` yang benar.

## Roadmap & daftar materi

### Fase 1 — Persiapan lingkungan
- **Editor, compiler, dan server:** `01-Persiapan-Setup/01-editor-compiler-dan-server.txt`.
- **Tes compile pertama:** `01-Persiapan-Setup/01-tes-compile.pwn`.
- **Hasil yang diharapkan:** compiler selesai tanpa error dan server memuat gamemode.

### Fase 2 — Dasar bahasa Pawn
- **Variabel dan tipe data:** integer, `Float:`, `bool:`, string, lingkup, dan nilai awal.
- **Operator dan percabangan:** aritmetika, perbandingan, logika, `if`, dan `switch`.
- **Perulangan:** `for`, `while`, penghitung, dan batas iterasi.
- **Array dan enum:** indeks, `sizeof`, data pemain, dan field bertag.
- Baca materi dan jalankan latihan yang berpasangan di `02-Dasar-Sintaks-Pawn/`.

### Fase 3 — Callback dan fungsi
- Pelajari callback seperti `OnGameModeInit`, `OnPlayerConnect`, `OnPlayerSpawn`, dan `OnPlayerDisconnect`.
- Bedakan native, fungsi `stock`, dan fungsi `forward`/`public` yang dipanggil timer atau sistem callback.
- Latihan format teks dengan `format()` dan placeholder yang sesuai tipe.

### Fase 4 — Command dan dialog
- Baca argumen command dan validasi input sebelum mengubah data.
- Tangani `OnDialogResponse` dengan memeriksa `dialogid`, `response`, dan input.
- Jalankan `04-Command-dan-Dialog/01-latihan-command-dialog.pwn`.

### Fase 5 — MySQL
- Pelajari struktur tabel, `SELECT`, `INSERT`, `UPDATE`, query asynchronous, escaping, dan cache.
- Buat tabel dari `05-Database-MySQL/players.sql` dan periksa konfigurasi plugin/include.
- Kredensial pada contoh hanyalah placeholder. Jangan commit kredensial produksi.

### Fase 6 — Mini gamemode
- Gabungkan callback, data pemain, command, dialog, timer, kendaraan, dan object.
- Baca batasan latihan sebelum memakai pola contoh pada server produksi.

### Bonus — Kamus error dan debugging
- `Kamus-Error/01-kamus-error-dan-debugging.txt` menjelaskan pesan umum dengan penyebab dan contoh perbaikan.
- `Kamus-Error/01-debugging.pwn` menunjukkan penggunaan `printf()` di server console.

## Struktur folder
```text
pawn-handbook-id/
├── 01-Persiapan-Setup/
├── 02-Dasar-Sintaks-Pawn/
├── 03-Callback-dan-Fungsi/
├── 04-Command-dan-Dialog/
├── 05-Database-MySQL/
├── 06-Proyek-Mini-Gamemode/
├── Kamus-Error/
├── LICENSE
└── README.md
```

## Alat dan referensi
- Server package: [SA-MP Indonesia](https://sa-mp.co.id/)
- Editor: [Visual Studio Code](https://code.visualstudio.com/)
- Dokumentasi: [open.mp](https://open.mp/docs)

## Kontribusi
Pull request dan issue untuk koreksi, contoh yang lebih jelas, atau kompatibilitas versi sangat terbuka. Sertakan versi compiler, server, include, dan plugin jika melaporkan masalah.

## Lisensi
Proyek ini menggunakan lisensi MIT. Lihat [LICENSE](LICENSE).
