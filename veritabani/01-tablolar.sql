-- FİLOTA: Kurumsal Araç Filo Talep, Tahsis ve Masraf Takip Sistemi
-- Fiziksel Veritabanı Tablo Tanımları (3NF)
-- SQLite kullanımında yabancı anahtar denetimi için çalıştırma öncesi: PRAGMA foreign_keys = ON;

CREATE TABLE personel (
    personel_id     INTEGER PRIMARY KEY,
    sicil_no        VARCHAR(10)  NOT NULL UNIQUE,
    ad_soyad        VARCHAR(60)  NOT NULL,
    birim           VARCHAR(40)  NOT NULL CHECK (birim IN ('Saha Operasyon', 'Satis', 'Bakim', 'Idari Isler', 'Filo Yonetimi')),
    eposta          VARCHAR(80)  NOT NULL UNIQUE,
    rol             VARCHAR(20)  NOT NULL CHECK (rol IN ('Personel', 'Yonetici', 'Filo Sorumlusu')),
    ehliyet_sinifi  VARCHAR(5)   NOT NULL CHECK (ehliyet_sinifi IN ('B', 'BE', 'C', 'D')),
    aktif_mi        INTEGER      NOT NULL DEFAULT 1 CHECK (aktif_mi IN (0, 1))
);

CREATE TABLE arac (
    arac_id         INTEGER PRIMARY KEY,
    plaka           VARCHAR(12)  NOT NULL UNIQUE,
    marka_model     VARCHAR(50)  NOT NULL,
    yakit_turu      VARCHAR(15)  NOT NULL CHECK (yakit_turu IN ('Dizel', 'Benzin', 'Hibrit', 'Elektrik')),
    guncel_km       INTEGER      NOT NULL CHECK (guncel_km >= 0),
    durum           VARCHAR(20)  NOT NULL DEFAULT 'Musait' CHECK (durum IN ('Musait', 'Gorevde', 'Bakimda'))
);

CREATE TABLE arac_talebi (
    talep_id         INTEGER PRIMARY KEY,
    personel_id      INTEGER      NOT NULL REFERENCES personel(personel_id),
    gidilecek_yer    VARCHAR(100) NOT NULL,
    gorev_amaci      VARCHAR(150) NOT NULL,
    baslangic_tarihi DATE         NOT NULL,
    bitis_tarihi     DATE         NOT NULL,
    durum            VARCHAR(20)  NOT NULL DEFAULT 'Beklemede'
                     CHECK (durum IN ('Beklemede', 'Onaylandi', 'Reddedildi', 'Tahsis Edildi', 'Tamamlandi')),
    onaylayan_id     INTEGER      REFERENCES personel(personel_id),
    red_nedeni       VARCHAR(150),
    talep_tarihi     DATE         NOT NULL,
    CHECK (bitis_tarihi >= baslangic_tarihi)
);

CREATE TABLE gorev_tahsis (
    tahsis_id       INTEGER PRIMARY KEY,
    talep_id        INTEGER      NOT NULL UNIQUE REFERENCES arac_talebi(talep_id),
    arac_id         INTEGER      NOT NULL REFERENCES arac(arac_id),
    teslim_eden_id  INTEGER      NOT NULL REFERENCES personel(personel_id),
    teslim_km       INTEGER      NOT NULL CHECK (teslim_km >= 0),
    iade_km         INTEGER,
    teslim_tarihi   DATE         NOT NULL,
    iade_tarihi     DATE,
    tahsis_durumu   VARCHAR(20)  NOT NULL DEFAULT 'Acik' CHECK (tahsis_durumu IN ('Acik', 'Iade Edildi')),
    CHECK (iade_km IS NULL OR iade_km >= teslim_km),
    CHECK (iade_tarihi IS NULL OR iade_tarihi >= teslim_tarihi)
);

CREATE TABLE yakit_masraf (
    masraf_id       INTEGER PRIMARY KEY,
    tahsis_id       INTEGER       NOT NULL REFERENCES gorev_tahsis(tahsis_id),
    fis_no          VARCHAR(20)   NOT NULL UNIQUE,
    fis_tarihi      DATE          NOT NULL,
    yakit_litre     DECIMAL(6,2)  NOT NULL CHECK (yakit_litre > 0),
    tutar_tl        DECIMAL(10,2) NOT NULL CHECK (tutar_tl > 0),
    odeme_turu      VARCHAR(20)   NOT NULL CHECK (odeme_turu IN ('Sirket Karti', 'Tasit Tanima', 'Nakit'))
);
