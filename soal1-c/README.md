# SOAL 1C — Halaman Coming Soon: Build-time vs Runtime Variable

> **Mata Kuliah:** Networking and Cloud Computing
> **Tipe:** Praktik

---

## Pengumpulan

> Simpan semua file dan screenshot dalam **repo GitHub** dengan format nama:
> **`nim-nama-soal-1c`**
> Contoh: `2024SI001-azkakayyzka-soal-1c`

- File `Dockerfile` dan `docker-compose.yml` buatanmu
- Screenshot halaman Coming Soon di browser (semua data ter-inject, termasuk waktu build otomatis)
- Screenshot `docker inspect` yang membuktikan perbedaan antara kedua jenis variabel

---

## Deskripsi Soal

File `html/index.html` dan `html/style.css` sudah disediakan. Di dalam `index.html` terdapat teks-teks **PLACEHOLDER** yang harus diganti dengan data website Coming Soon milikmu.

**Tugasmu:**
Buat `Dockerfile` dan `docker-compose.yml` dengan ketentuan berikut:
1. Semua placeholder di HTML terganti otomatis saat build — tanpa mengubah file HTML atau CSS.
2. Placeholder `BUILD_TIME_PLACEHOLDER` harus diisi dengan **waktu build yang di-generate otomatis** (bukan diisi manual) dalam zona waktu Asia/Jakarta.
3. Satu variabel (`RUNTIME_ENV_PLACEHOLDER`) harus **tetap bisa diakses dari dalam container yang sedang berjalan** melalui environment variable — bukan hanya saat build saja.

---

## File yang Sudah Tersedia (jangan diubah)

### `html/index.html`

```html
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>SITE_NAME_PLACEHOLDER — Segera Hadir</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>

  <div class="bg-ring bg-ring--1"></div>
  <div class="bg-ring bg-ring--2"></div>

  <main class="wrapper">

    <div class="badge-top">
      <span class="badge-dot"></span> Dalam Pengembangan
    </div>

    <div class="logo">🚀</div>

    <h1 class="site-name">SITE_NAME_PLACEHOLDER</h1>
    <p class="tagline">TAGLINE_PLACEHOLDER</p>

    <div class="launch-card">
      <p class="launch-label">🗓️ Target Peluncuran</p>
      <p class="launch-date">LAUNCH_DATE_PLACEHOLDER</p>
    </div>

    <div class="divider"></div>

    <div class="features">
      <div class="feature">
        <span>⚡</span>
        <p>Performa Tinggi</p>
      </div>
      <div class="feature">
        <span>🔒</span>
        <p>Aman &amp; Terpercaya</p>
      </div>
      <div class="feature">
        <span>📱</span>
        <p>Responsive</p>
      </div>
    </div>

    <div class="divider"></div>

    <p class="notify-text">Ingin mendapat notifikasi saat kami live?</p>
    <div class="contact-chip">
      <span>✉️</span>
      <span>CONTACT_EMAIL_PLACEHOLDER</span>
    </div>

    <footer class="footer">
      <p>Dibuat oleh <strong>OWNER_NAME_PLACEHOLDER</strong></p>
      <p class="footer-sub">Dibangun dengan Docker &amp; Nginx · UAS Praktik 2026</p>
      <p class="footer-meta">ENV: RUNTIME_ENV_PLACEHOLDER · Build: BUILD_TIME_PLACEHOLDER</p>
    </footer>

  </main>
</body>
</html>
```

### `html/style.css`

```css
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

:root {
  --primary:  #e84393;
  --accent:   #6c63ff;
  --dark:     #0d0d1a;
  --text:     #eeeeff;
  --muted:    #7777aa;
  --border:   rgba(232, 67, 147, 0.2);
  --shadow:   0 12px 48px rgba(0,0,0,0.7);
  --radius:   20px;
}

body {
  min-height: 100vh;
  background: var(--dark);
  font-family: 'Segoe UI', system-ui, sans-serif;
  color: var(--text);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 32px 20px;
  overflow-x: hidden;
}

.bg-ring {
  position: fixed; border-radius: 50%;
  border: 1px solid; pointer-events: none; z-index: 0;
  animation: spin 20s linear infinite;
}
.bg-ring--1 {
  width: 600px; height: 600px;
  border-color: rgba(232,67,147,0.08);
  top: 50%; left: 50%; transform: translate(-50%,-50%);
}
.bg-ring--2 {
  width: 900px; height: 900px;
  border-color: rgba(108,99,255,0.05);
  top: 50%; left: 50%; transform: translate(-50%,-50%);
  animation-duration: 35s; animation-direction: reverse;
}
@keyframes spin { from{transform:translate(-50%,-50%) rotate(0deg)} to{transform:translate(-50%,-50%) rotate(360deg)} }

.wrapper {
  position: relative; z-index: 1;
  max-width: 520px; width: 100%;
  text-align: center;
}

/* ── Badge ── */
.badge-top {
  display: inline-flex; align-items: center; gap: 7px;
  background: rgba(232,67,147,0.1);
  border: 1px solid var(--border);
  color: var(--primary);
  font-size: 0.73rem; font-weight: 700;
  letter-spacing: 0.1em; text-transform: uppercase;
  padding: 5px 14px; border-radius: 999px; margin-bottom: 32px;
}
.badge-dot {
  width: 7px; height: 7px; border-radius: 50%;
  background: var(--primary);
  animation: blink 1.4s ease-in-out infinite;
}
@keyframes blink { 0%,100%{opacity:1} 50%{opacity:0.3} }

/* ── Logo & Name ── */
.logo { font-size: 4rem; display: block; margin-bottom: 20px; }

.site-name {
  font-size: 3rem; font-weight: 900;
  letter-spacing: -0.04em;
  background: linear-gradient(90deg, #fff 30%, var(--primary) 100%);
  -webkit-background-clip: text; -webkit-text-fill-color: transparent;
  background-clip: text; margin-bottom: 12px; line-height: 1;
}

.tagline { font-size: 1rem; color: var(--muted); margin-bottom: 36px; }

/* ── Launch Card ── */
.launch-card {
  background: rgba(232,67,147,0.08);
  border: 1px solid var(--border);
  border-radius: var(--radius);
  padding: 24px 32px;
  margin-bottom: 32px;
  display: inline-block;
  min-width: 280px;
}
.launch-label { font-size: 0.78rem; color: var(--muted); text-transform: uppercase; letter-spacing: 0.1em; margin-bottom: 8px; }
.launch-date  { font-size: 1.6rem; font-weight: 800; color: var(--primary); }

/* ── Divider ── */
.divider {
  height: 1px;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.08), transparent);
  margin: 24px 0;
}

/* ── Features ── */
.features { display: flex; justify-content: center; gap: 32px; margin: 4px 0; }
.feature { text-align: center; }
.feature span { font-size: 1.8rem; display: block; margin-bottom: 6px; }
.feature p { font-size: 0.8rem; color: var(--muted); }

/* ── Contact ── */
.notify-text { font-size: 0.9rem; color: var(--muted); margin-bottom: 12px; }
.contact-chip {
  display: inline-flex; align-items: center; gap: 8px;
  background: rgba(255,255,255,0.05);
  border: 1px solid rgba(255,255,255,0.1);
  padding: 8px 20px; border-radius: 999px;
  font-size: 0.88rem; color: var(--text);
}

/* ── Footer ── */
.footer { margin-top: 40px; font-size: 0.78rem; color: var(--muted); line-height: 2; }
.footer strong { color: var(--text); }
.footer-sub { opacity: 0.6; font-size: 0.72rem; }
.footer-meta { opacity: 0.45; font-size: 0.68rem; font-family: 'Courier New', monospace; margin-top: 4px; }

@media (max-width: 480px) {
  .site-name { font-size: 2.2rem; }
  .features { gap: 16px; }
}
```

---

## Yang Harus Kamu Buat

### 1. `Dockerfile`
Buat Dockerfile yang menggunakan `nginx:alpine` sebagai base image dan memastikan semua placeholder berikut terganti saat build:

| Placeholder | Ketentuan Pengisian |
|-------------|---------------------|
| `SITE_NAME_PLACEHOLDER` | Nama website Coming Soon-mu |
| `TAGLINE_PLACEHOLDER` | Tagline singkat website |
| `LAUNCH_DATE_PLACEHOLDER` | Tanggal target peluncuran |
| `OWNER_NAME_PLACEHOLDER` | Namamu sebagai pemilik |
| `CONTACT_EMAIL_PLACEHOLDER` | Email kontakmu |
| `RUNTIME_ENV_PLACEHOLDER` | Nilai environment (`production` / `staging`) |
| `BUILD_TIME_PLACEHOLDER` | **Wajib di-generate otomatis** saat build dalam format `dd Mmm yyyy HH:MM WIB` — tidak boleh diisi manual |

**Ketentuan tambahan:**
- Nilai untuk `RUNTIME_ENV_PLACEHOLDER` harus **juga tersimpan sebagai environment variable di dalam container** sehingga tetap bisa diakses saat container berjalan (bukan hanya saat build).
- Package yang diinstall untuk keperluan generate waktu harus dihapus setelah digunakan agar tidak membebani image.

### 2. `docker-compose.yml`
Buat file docker-compose yang menjalankan image pada port yang berbeda dengan anggota kelompokmu dan memastikan nilai-nilai di atas dapat diteruskan ke proses build.

---

## Hasil yang Diharapkan

Setelah menjalankan:
```bash
docker-compose up -d --build
```

- Buka browser → semua teks PLACEHOLDER sudah terganti, termasuk waktu build yang terisi otomatis
- Perintah berikut membuktikan perbedaan antara dua jenis variabel yang kamu gunakan:
  ```bash
  # Cek environment variable yang tersedia di container saat berjalan
  docker inspect $(docker-compose ps -q web) --format '{{json .Config.Env}}'
  ```
  - Variabel `RUNTIME_ENV` **harus muncul** di output
  - Variabel lain seperti `SITE_NAME` **tidak boleh muncul** (hanya ada saat build)

---

## Bukti Pengerjaan

**Mahasiswa:** Azka Kayyizka · NIM: 2024SI001  
**Port:** `8202` | **Tanggal:** 03 Juli 2026

### Perintah yang Dijalankan

```bash
docker compose up -d --build
```

### Verifikasi Placeholder

```bash
$ docker compose exec web grep "PLACEHOLDER" /usr/share/nginx/html/index.html
# (tidak ada output) → PASSED: semua placeholder sudah terganti
```

### Screenshot `cat /usr/share/nginx/html/index.html`

```html
<title>TechSpace ID — Segera Hadir</title>
...
<h1 class="site-name">TechSpace ID</h1>
<p class="tagline">Platform belajar teknologi untuk generasi masa depan</p>
<p class="launch-date">17 Agustus 2026</p>
...
<span>hello@techspace.id</span>
<p>Dibuat oleh <strong>Azka kayyzka</strong></p>
<p class="footer-meta">production · Build: 03 Jul 2026 21:48 WIB</p>
```

> `BUILD_TIME_PLACEHOLDER` diisi otomatis oleh `date` command dalam container saat build — bukan diisi manual.

### Verifikasi Variable Runtime (`docker inspect`)

```bash
$ docker inspect soal-1c-web-1 --format '{{json .Config.Env}}'
```

```
["PATH=...", "NGINX_VERSION=1.31.2", ..., "RUNTIME_ENV=production"]
```

- `RUNTIME_ENV=production` **muncul** di environment container → tersedia saat container berjalan (runtime)
- `SITE_NAME`, `TAGLINE`, dll **tidak muncul** → hanya tersedia saat proses build, tidak dibawa ke runtime

### Screenshot Browser

![Soal 1C — Tampilan Browser](screenshot.png)