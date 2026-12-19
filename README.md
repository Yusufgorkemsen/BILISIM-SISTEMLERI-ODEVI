# FİLOTA – Kurumsal Araç Filo Talep, Tahsis ve Masraf Takip Sistemi

- **Ders:** Bilişim Sistemleri ve Teknolojileri Bölümü – Sistem Analizi ve Tasarımı
- **Hazırlayan:** Yusuf Görkem Şen (`2501022007`)
- **Öğretim Elemanı:** Tuncay Sevindik
- **Teslim Tarihi:** 25.12.2026

## Sistemin Kısa Tanımı
**FİLOTA**, kurgusal **Marmara Teknik Saha Hizmetleri A.Ş.** (145 çalışan, 16 şirket aracı, günlük ortalama 22–30 görev hareketi) için geliştirilmiş kurumsal araç talep, yönetici onayı, filo tahsis/teslim-iade ve yakıt masraf takip sistemidir. Mevcut kâğıt "Araç Çıkış Defteri", WhatsApp yazışmaları ve aylık Excel takibinden kaynaklanan çakışma, gecikme ve maliyet belirsizliği sorunlarını ortadan kaldırmak üzere tasarlanmıştır.

## Klasör Yapısı

```text
BILISIM-SISTEMLERI-ODEVI/
├── README.md
├── rapor/
│   ├── sistem-tasarim-dosyasi.md
│   └── sistem-tasarim-dosyasi.pdf
├── diyagramlar/
│   ├── 01-gantt.mmd / .svg
│   ├── 02-ifad.mmd / .svg
│   ├── 03-vad-baglam.mmd / .svg
│   ├── 04-vad-duzey1.mmd / .svg
│   ├── 05-er-diyagrami.mmd / .svg
│   ├── 06-akis-cizelgesi.mmd / .svg
│   ├── 07-ekran-hiyerarsi.mmd / .svg
│   └── 08-karar-agaci.mmd / .svg
├── ekranlar/
│   └── stitch-istemleri.md        (Google Stitch ekran kartları ve istemleri)
└── veritabani/
    ├── 01-tablolar.sql            (3NF fiziksel tablo tanımları)
    ├── 02-ornek-veri.sql          (Örnek veri kayıtları)
    └── 03-sorgular.sql            (Raporlama ve istisna sorguları)
```

## Google Stitch ile UI Prototipi Oluşturma
1. [ekranlar/stitch-istemleri.md](ekranlar/stitch-istemleri.md) dosyasını açın.
2. [https://stitch.google.com/z](https://stitch.google.com/z) adresine giderek her ekran (`E-01` – `E-08`) için verilen istemleri yapıştırın.
3. Üretilen ekran görsellerini `ekranlar/E-01.png` ... `ekranlar/E-08.png` olarak bu klasöre ekleyin.
