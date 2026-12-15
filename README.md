# Catatan Galon & LPG

Aplikasi web untuk mencatat pembelian dan pengeluaran galon air dan gas LPG. Data disimpan di Supabase, bisa diekspor ke Excel, dan di-hosting gratis di GitHub Pages.

## Isi proyek

- `index.html` : seluruh aplikasi (tampilan, login, CRUD, ekspor Excel)
- `config.js` : URL dan anon key Supabase
- `schema.sql` : tabel database dan aturan keamanan (RLS)

## 1. Siapkan Supabase

1. Buat project di https://supabase.com/dashboard.
2. Buka **SQL Editor**, tempel isi `schema.sql`, lalu **Run**.
3. Buka **Project Settings > API**, salin **Project URL** dan **anon public key** ke `config.js`.
4. (Opsional, memudahkan) **Authentication > Providers > Email**: matikan *Confirm email* agar akun baru bisa langsung masuk.

Anon key memang publik, tetapi data aman karena RLS membatasi tiap pengguna hanya ke barisnya sendiri. Jangan pernah menaruh `service_role` key di repo.

## 2. Uji di komputer

```bash
python3 -m http.server 8000
```

Buka http://localhost:8000, buat akun, lalu coba tambah catatan.

## 3. Upload ke GitHub

Buat repository kosong di GitHub (misalnya `catatan-galon-lpg`), lalu:

```bash
git init
git add .
git commit -m "Aplikasi catatan galon dan LPG"
git branch -M main
git remote add origin https://github.com/USERNAME/catatan-galon-lpg.git
git push -u origin main
```

## 4. Aktifkan GitHub Pages

1. Di repo: **Settings > Pages**.
2. *Source*: **Deploy from a branch**, branch `main`, folder `/ (root)`, lalu **Save**.
3. Tunggu 1 sampai 2 menit. Alamatnya: `https://USERNAME.github.io/catatan-galon-lpg/`.

## 5. Atur Supabase untuk alamat tersebut

Di **Authentication > URL Configuration**, isi *Site URL* dengan alamat GitHub Pages di atas.

## Ekspor Excel

Tombol **Ekspor Excel** ada di halaman Riwayat dan Akun. File `.xlsx` berisi dua sheet: **Catatan** (semua transaksi, total memakai rumus) dan **Rekap bulanan** (jumlah dan pengeluaran per bulan beserta total).
