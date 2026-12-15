# Portfolio Muhammad Ridho Alfiansyah

Website portofolio pribadi untuk program **EKSIS 2026** berbasis HTML5, CSS3, dan Vanilla JavaScript dengan integrasi cloud database **Supabase**.

## Fitur
- **Responsive Design**: Tata letak adaptif untuk smartphone (hingga layar 320px), tablet, dan desktop.
- **Dark Mode**: Pilihan tema terang dan gelap yang tersimpan otomatis di `localStorage`.
- **Kontak & Buku Tamu**: Pengiriman dan tampilan pesan langsung ke cloud database Supabase dengan validasi input dan penyamaran alamat email.

## Tech Stack
- **Frontend**: HTML5 Semantik, CSS3 murni (Flexbox & CSS Grid), Vanilla JavaScript.
- **Database**: [Supabase](https://supabase.com) (PostgreSQL Cloud + Row Level Security).
- **Icons**: Font Awesome 6.

## Struktur Direktori
```text
IAN/
├── index.html               # Halaman utama portofolio
├── README.md                # Dokumentasi proyek
├── .gitignore               # Konfigurasi file yang diabaikan Git
├── supabase/
│   └── schema.sql           # Skrip DDL tabel & RLS Supabase
├── capylingo/
│   ├── index.html           # Aplikasi web interaktif CapyLingo
│   └── capylingo-redesign.css
└── assets/
    ├── css/
    │   └── style.css        # Stylesheet utama & variabel tema
    ├── js/
    │   └── main.js          # Logika interaktif & koneksi Supabase
    └── img/
        ├── profile.webp     # Foto profil teroptimasi
        ├── thumb-portfolio.webp
        └── thumb-capylingo.webp
```

## Menjalankan Proyek Secara Lokal
Proyek ini berjalan langsung di browser tanpa memerlukan server backend khusus:
1. Buka folder proyek di editor (misalnya VS Code).
2. Jalankan ekstensi **Live Server** atau buka `index.html` di browser.

## Konfigurasi Supabase
Konfigurasi database diatur pada objek `SUPABASE_CONFIG` di `assets/js/main.js`, dan skema tabel `public.messages` beserta kebijakan Row Level Security (RLS) tersedia di `supabase/schema.sql`.

## Deployment
Repositori ini siap di-deploy ke [Vercel](https://vercel.com) atau GitHub Pages dengan menghubungkan repositori GitHub ini ke platform deployment pilihan Anda.
