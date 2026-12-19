-- FİLOTA: Örnek Veri Yükleme Betiği (Her tabloda en az 5 kayıt)

INSERT INTO personel (personel_id, sicil_no, ad_soyad, birim, eposta, rol, ehliyet_sinifi, aktif_mi) VALUES
(1, 'MTH-101', 'Ahmet Kaya',    'Saha Operasyon', 'ahmet.kaya@marmarateknik.com',    'Personel',       'B',  1),
(2, 'MTH-102', 'Selin Demir',   'Satis',          'selin.demir@marmarateknik.com',   'Personel',       'B',  1),
(3, 'MTH-103', 'Burak Yilmaz',  'Bakim',          'burak.yilmaz@marmarateknik.com',  'Personel',       'BE', 1),
(4, 'MTH-104', 'Zeynep Arslan', 'Saha Operasyon', 'zeynep.arslan@marmarateknik.com', 'Yonetici',       'B',  1),
(5, 'MTH-105', 'Murat Ozturk',  'Satis',          'murat.ozturk@marmarateknik.com',  'Yonetici',       'B',  1),
(6, 'MTH-106', 'Canan Celik',   'Filo Yonetimi',  'canan.celik@marmarateknik.com',   'Filo Sorumlusu', 'B',  1);

INSERT INTO arac (arac_id, plaka, marka_model, yakit_turu, guncel_km, durum) VALUES
(1, '34MTH101', 'Renault Megane',        'Dizel',  48250, 'Musait'),
(2, '34MTH102', 'Ford Focus',            'Dizel',  61400, 'Gorevde'),
(3, '34MTH103', 'Fiat Doblo Cargo',      'Dizel',  84120, 'Musait'),
(4, '34MTH104', 'Toyota Corolla Hibrit', 'Hibrit', 29500, 'Musait'),
(5, '34MTH105', 'Volkswagen Caddy',      'Dizel',  95300, 'Bakimda'),
(6, '34MTH106', 'Dacia Duster',          'Benzin', 53800, 'Gorevde');

INSERT INTO arac_talebi (talep_id, personel_id, gidilecek_yer, gorev_amaci, baslangic_tarihi, bitis_tarihi, durum, onaylayan_id, red_nedeni, talep_tarihi) VALUES
(1, 1, 'Gebze OSB',       'Saha sensor montaj kontrolu',         '2026-12-02', '2026-12-02', 'Tamamlandi',    4,    NULL, '2026-12-01'),
(2, 2, 'Bursa Nilufer',   'Kurumsal musteri sozlesme gorusmesi', '2026-12-05', '2026-12-06', 'Tamamlandi',    5,    NULL, '2026-12-04'),
(3, 3, 'Izmit Korfez',    'Jenerator periyodik bakim gorevi',    '2026-12-17', '2026-12-18', 'Tahsis Edildi', 4,    NULL, '2026-12-16'),
(4, 1, 'Tekirdag Corlu',  'Acil saha ariza mudahalesi',          '2026-12-15', '2026-12-16', 'Tahsis Edildi', 4,    NULL, '2026-12-14'),
(5, 2, 'Sakarya Arifiye', 'Yeni musteri kesif ziyareti',         '2026-12-19', '2026-12-19', 'Onaylandi',     5,    NULL, '2026-12-17'),
(6, 2, 'Yalova Merkez',   'Teklif dosyasi teslimi',              '2026-12-20', '2026-12-20', 'Beklemede',     NULL, NULL, '2026-12-18'),
(7, 3, 'Edirne Merkez',   'Saha kesif ziyareti',                 '2026-12-10', '2026-12-10', 'Reddedildi',    4,    'Ayni bolgede mevcut saha ekibi bulunmaktadir.', '2026-12-09'),
(8, 3, 'Adapazari OSB',   'Pano bakim ve olcum gorevi',          '2026-12-21', '2026-12-21', 'Onaylandi',     4,    NULL, '2026-12-18'),
(9, 1, 'Pendik Teknopark','Ekipman sevkiyat ve kurulum',         '2026-12-08', '2026-12-08', 'Tamamlandi',    4,    NULL, '2026-12-07');

INSERT INTO gorev_tahsis (tahsis_id, talep_id, arac_id, teslim_eden_id, teslim_km, iade_km, teslim_tarihi, iade_tarihi, tahsis_durumu) VALUES
(1, 1, 1, 6, 48000, 48250, '2026-12-02', '2026-12-02', 'Iade Edildi'),
(2, 2, 4, 6, 29050, 29500, '2026-12-05', '2026-12-06', 'Iade Edildi'),
(3, 3, 2, 6, 61400, NULL,  '2026-12-17', NULL,         'Acik'),
(4, 4, 6, 6, 53800, NULL,  '2026-12-15', NULL,         'Acik'),
(5, 9, 3, 6, 83900, 84120, '2026-12-08', '2026-12-08', 'Iade Edildi');

INSERT INTO yakit_masraf (masraf_id, tahsis_id, fis_no, fis_tarihi, yakit_litre, tutar_tl, odeme_turu) VALUES
(1, 1, 'FIS-2026-001', '2026-12-02', 20.50,  922.50,  'Tasit Tanima'),
(2, 2, 'FIS-2026-002', '2026-12-05', 24.00, 1056.00,  'Tasit Tanima'),
(3, 2, 'FIS-2026-003', '2026-12-06', 12.50,  550.00,  'Sirket Karti'),
(4, 3, 'FIS-2026-004', '2026-12-17', 35.00, 1575.00,  'Tasit Tanima'),
(5, 4, 'FIS-2026-005', '2026-12-16', 28.40, 1278.00,  'Sirket Karti'),
(6, 5, 'FIS-2026-006', '2026-12-08', 18.20,  819.00,  'Nakit');
