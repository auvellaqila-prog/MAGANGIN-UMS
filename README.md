# MAGANGIN-UMS

Sistem Pengelolaan Magang UMS — aplikasi web (`web/index.html`) dan proyek Flutter (`lib/main.dart`) yang terhubung penuh ke Supabase (Database, Storage, Realtime, dan RLS) untuk **5 role**: Mahasiswa, Dosen Pembimbing, Pembimbing Lapangan, Kaprodi, dan Admin.

## Cara Pasang

1. Buka **Supabase Dashboard → SQL Editor** pada proyek `jpvmfcysamqwzqevoflf`.
2. Jalankan seluruh isi file [`supabase/schema.sql`](supabase/schema.sql). Script bersifat idempotent (aman dijalankan berulang) dan tidak menghapus tabel atau data lama.
   - Menambahkan/memastikan tabel: `profiles`, `pembimbing_mahasiswa`, `peluang_magang`, `pengajuan_magang`, `surat_magang`, `logbook`, `konsultasi`, `laporan`, `penempatan_magang`, `jadwal_seminar`, `penilaian`.
   - Mengaktifkan bucket privat Storage **`magangin-files`**, **RLS** per role & bimbingan, **Realtime**, trigger alur status, serta penguncian nilai final.
3. Buat akun di **Authentication → Users** dan baris yang cocok di `public.profiles` untuk masing-masing role:
   - `mahasiswa`: Nadia Putri (`nadia@gmail.com`) dan Tiara Amelia (`mahasiswa@gmail.com`)
   - `dosen`: Dr. Rina
   - `lapangan`: Pembimbing Lapangan
   - `kaprodi`: Kaprodi
   - `admin`: Admin
4. Pastikan relasi bimbingan di `public.pembimbing_mahasiswa` sudah terhubung (jika akun dibuat *setelah* menjalankan SQL, jalankan ulang bagian 3 di `supabase/schema.sql`).
5. Jalankan `web/index.html` lewat local web server (atau `flutter run -d chrome`). `build/web/index.html` sudah disamakan dengan `web/index.html`.
