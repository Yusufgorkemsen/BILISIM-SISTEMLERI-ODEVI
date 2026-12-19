# FİLOTA – Ekran Tasarım Kartları ve Google Stitch İstemleri

Bu dosya, ödev rehberinin **3.2 Google Stitch ile ekran tasarımı** kurallarına uygun olarak, **Ekran Hiyerarşisi (`07-ekran-hiyerarsi.mmd`)** ve **Veri Sözlüğü** tamamlandıktan sonra hazırlanmıştır.

Google Stitch adresi: [https://stitch.google.com/z](https://stitch.google.com/z) (veya `stitch.withgoogle.com`)

---

## 1. Ortak Tasarım Dili (Tüm Ekranlar İçin Sabit)

- **Platform:** Masaüstü Web Uygulaması (`1440x900` genişlik, sol sabit gezinme menüsü + üst kullanıcı çubuğu).
- **Görsel Stil:** Sade, kurumsal, yüksek okunabilirlikli yönetim paneli (B2B SaaS / Kurumsal Filo Yönetim Paneli).
- **Renk Paleti:**
  - Ana Renk (Primary): Kurumsal Lacivert `#1E3A8A`
  - Vurgu / İkincil: Çelik Mavi `#2563EB`
  - Arka Plan: Açık Gri `#F8FAFC`, Kart Zemini: Beyaz `#FFFFFF`, Kenarlık: `#E2E8F0`
  - Metin: Koyu Arduvaz `#0F172A` ve İkincil Gri `#475569`
  - Durum Rozetleri: Müsait / Onaylandı (`#16A34A` yeşil), Beklemede (`#D97706` amber), Görevde (`#2563EB` mavi), Bakımda / Reddedildi (`#DC2626` kırmızı)
- **Yazı Tipi:** `Inter`, net tablo hizalamaları (sayılar sağa veya tabuler hizalı), belirgin birincil ve ikincil düğmeler.
- **Tutarlılık Kuralı:** Tüm ekranlarda gösterilen alan adları, Sistem Tasarım Dosyası Bölüm 5.5'teki **Veri Sözlüğü** ile birebir aynıdır.

---

## 2. Ekran Tanım Kartları ve Stitch İstemleri

### E-01 – Sistem Girişi

| Özellik | Değer |
|---|---|
| **Ekran Kodu** | E-01 |
| **Kullanıcı Rolü** | Tüm Roller (`Personel`, `Yonetici`, `Filo Sorumlusu`) |
| **Amaç** | Kurumsal e-posta ve şifre ile kimlik doğrulama ve rol bazlı ana panele yönlendirme. |
| **Veri Sözlüğü Alanları** | `personel.eposta`, `personel.rol` (oturum sonrası), `personel.aktif_mi` |
| **Düğmeler** | `Giriş Yap` (birincil), `Şifremi Unuttum` (ikincil bağlantı) |
| **Gittiği Ekranlar** | `E-02 Ana Panel` |

**Google Stitch İstemi (`E-01`):**
> Kurumsal web uygulaması giriş ekranı tasarla. Sistem adı: "FİLOTA – Marmara Teknik Saha Hizmetleri A.Ş. Araç Filo Yönetim Sistemi". Masaüstü web (1440x900). Ortalanmış sade bir kart içinde: üstte şirket logosu ve başlık, altında "eposta" giriş alanı (örnek placeholder: ad.soyad@marmarateknik.com) ve "Şifre" alanı, "Beni Hatırla" onay kutusu, kurumsal lacivert (#1E3A8A) "Giriş Yap" birincil düğmesi ve altında "Şifremi Unuttum" bağlantısı bulunsun. Arka plan açık gri (#F8FAFC), font Inter, profesyonel ve kurumsal ton.

---

### E-02 – Ana Panel (Gösterge Tablosu)

| Özellik | Değer |
|---|---|
| **Ekran Kodu** | E-02 |
| **Kullanıcı Rolü** | Tüm Roller (rolüne göre kısayollar görünür) |
| **Amaç** | Filo durumunu, bekleyen talepleri ve geciken iade uyarılarını özet olarak görmek ve modüllere geçmek. |
| **Veri Sözlüğü Alanları** | `arac.durum` (Müsait / Görevde / Bakımda sayıları), `arac_talebi.durum`, `gorev_tahsis.tahsis_durumu`, `arac_talebi.bitis_tarihi` |
| **Düğmeler** | Sol menü bağlantıları (`Yeni Talep`, `Onay Yönetimi`, `Tahsis ve İade`, `Yakıt Masraf`, `Raporlar`, `Araç Envanteri`), `Yeni Araç Talebi Oluştur` |
| **Gittiği Ekranlar** | `E-03`, `E-04`, `E-05`, `E-06`, `E-07` |

**Google Stitch İstemi (`E-02`):**
> Kurumsal masaüstü web uygulaması ana panel (dashboard) ekranı tasarla. Sistem: "FİLOTA". Sol tarafta koyu lacivert (#1E3A8A) sabit kenar çubuğu (menü öğeleri: Ana Panel, E-03 Araç Taleplerim, E-04 Talep Onayları, E-05 Araç Tahsis & İade, E-06 Yakıt Masrafları, E-07 Filo Raporları, E-08 Araç Envanteri). Üstte kullanıcı bilgisi ("Canan Çelik – Filo Sorumlusu") ve "Çıkış". Ana içerikte üstte 4 özet kart: "Müsait Araçlar (3)", "Görevdeki Araçlar (2)", "Onay Bekleyen Talepler (1)", "Geciken İadeler (1 - kırmızı vurgu)". Alt bölümde solda "Son Araç Talepleri" tablosu (talep_id, ad_soyad, gidilecek_yer, baslangic_tarihi, durum rozetleri), sağda ise hızlı aksiyon düğmesi "+ Yeni Araç Talebi" ve "Gecikme Uyarıları" kutusu olsun. Açık gri (#F8FAFC) zemin, beyaz kartlar, Inter yazı tipi.

---

### E-03 – Yeni Araç Talebi ve Taleplerim

| Özellik | Değer |
|---|---|
| **Ekran Kodu** | E-03 |
| **Kullanıcı Rolü** | `Personel` (Talep Eden Personel) |
| **Amaç** | Çalışanın yeni görev aracı talebi oluşturması ve geçmiş taleplerinin onay/tahsis durumunu izlemesi. |
| **Veri Sözlüğü Alanları** | `arac_talebi.talep_id`, `arac_talebi.gidilecek_yer`, `arac_talebi.gorev_amaci`, `arac_talebi.baslangic_tarihi`, `arac_talebi.bitis_tarihi`, `arac_talebi.durum`, `arac_talebi.red_nedeni`, `arac.plaka` (tahsis edilmişse) |
| **Düğmeler** | `Talebi Gönder` (birincil), `Temizle` (ikincil) |
| **Gittiği Ekranlar** | `E-02 Ana Panel` |

**Google Stitch İstemi (`E-03`):**
> FİLOTA masaüstü web uygulamasının "E-03 Yeni Araç Talebi ve Taleplerim" ekranını tasarla. Sol menü ve üst çubuk aynı kurumsal lacivert (#1E3A8A) tasarımda kalsın. Sayfa iki bölümden oluşsun: Üstte "Yeni Araç Talebi Oluştur" kart formu içinde iki sütunlu yerleşimde şu alanlar olsun: "gidilecek_yer" (metin kutusu), "gorev_amaci" (metin alanı), "baslangic_tarihi" (tarih seçici), "bitis_tarihi" (tarih seçici) ve sağ altta "Talebi Gönder" (lacivert birincil) ile "Temizle" (gri ikincil) düğmeleri. Altta ise "Taleplerim" tablosu yer alsın; sütunlar: talep_id, gidilecek_yer, gorev_amaci, baslangic_tarihi, bitis_tarihi, durum (Beklemede / Onaylandi / Tahsis Edildi / Reddedildi renkli rozetler), atanmış plaka ve red_nedeni. Sade, kurumsal, okunabilir.

---

### E-04 – Talep Onay Yönetimi

| Özellik | Değer |
|---|---|
| **Ekran Kodu** | E-04 |
| **Kullanıcı Rolü** | `Yonetici` (Birim Yöneticisi) |
| **Amaç** | Birim yöneticisinin kendi birimine ait bekleyen araç taleplerini inceleyip onaylaması veya ret gerekçesi girerek reddetmesi. |
| **Veri Sözlüğü Alanları** | `arac_talebi.talep_id`, `personel.ad_soyad`, `personel.birim`, `arac_talebi.gidilecek_yer`, `arac_talebi.gorev_amaci`, `arac_talebi.baslangic_tarihi`, `arac_talebi.bitis_tarihi`, `arac_talebi.durum`, `arac_talebi.red_nedeni` |
| **Düğmeler** | `Onayla` (yeşil birincil), `Reddet` (kırmızı ikincil – `red_nedeni` açılır modalı), `Duruma Göre Filtrele` |
| **Gittiği Ekranlar** | `E-02 Ana Panel`, `E-07 Filo Kullanım ve Maliyet Raporu` |

**Google Stitch İstemi (`E-04`):**
> FİLOTA masaüstü web uygulamasının "E-04 Talep Onay Yönetimi" ekranını tasarla. Aynı sol menü ve üst çubuğu koru. Sayfa üstünde durum filtresi ("Tümü", "Beklemede", "Onaylandi", "Reddedildi") ve tarih aralığı filtresi bulunsun. Ana alanda "Birim Araç Talepleri" tablosu yer alsın; sütunlar: talep_id, ad_soyad, birim, gidilecek_yer, gorev_amaci, baslangic_tarihi - bitis_tarihi, durum rozeti ve İşlemler sütunu. Beklemede satırlarında yeşil "Onayla" ve kırmızı kenarlıklı "Reddet" düğmeleri bulunsun. Sağda veya alt çekmecede örnek bir "Ret Nedeni (red_nedeni) Giriş Kutusu" önizlemesi yer alsın. Kurumsal lacivert (#1E3A8A) tema, açık gri (#F8FAFC) arka plan.

---

### E-05 – Araç Tahsis, Teslim ve İade

| Özellik | Değer |
|---|---|
| **Ekran Kodu** | E-05 |
| **Kullanıcı Rolü** | `Filo Sorumlusu` |
| **Amaç** | Onaylanmış taleplere müsait araç atamak (teslim km kaydıyla) ve görevden dönen araçların iade km ve tarihini kapatmak. |
| **Veri Sözlüğü Alanları** | `arac_talebi.talep_id`, `personel.ad_soyad`, `personel.ehliyet_sinifi`, `arac.arac_id`, `arac.plaka`, `arac.marka_model`, `arac.guncel_km`, `gorev_tahsis.teslim_km`, `gorev_tahsis.iade_km`, `gorev_tahsis.teslim_tarihi`, `gorev_tahsis.iade_tarihi`, `gorev_tahsis.tahsis_durumu` |
| **Düğmeler** | `Aracı Tahsis Et ve Teslim Formu Yazdır` (birincil), `İadeyi Tamamla` (ikincil), `Araç Envanterine Git` |
| **Gittiği Ekranlar** | `E-08 Araç Envanter ve Durum Listesi`, `E-02 Ana Panel` |

**Google Stitch İstemi (`E-05`):**
> FİLOTA masaüstü web uygulamasının "E-05 Araç Tahsis, Teslim ve İade" ekranını tasarla. Aynı sol menü ve üst çubuğu koru. Üstte iki sekme olsun: "1. Onaylı Talebe Araç Tahsisi" ve "2. Açık Görev İade Alma". Aktif sekmede sol tarafta "Onaylı Talepler" listesi (talep_id, ad_soyad, ehliyet_sinifi, gidilecek_yer, tarih aralığı), sağ tarafta ise "Araç Atama Formu" kartı yer alsın: seçili talep özeti, "Müsait Araç Seçimi (arac.plaka - marka_model)", otomatik dolan "teslim_km" (salt okunur önizleme), "teslim_tarihi", uyarı kutusu ("Personelin açık tahsisi varsa sistem tahsise izin vermez") ve lacivert "Aracı Tahsis Et" birincil düğmesi. Altta ise "Açık Tahsisler (İade Bekleyenler)" tablosu (tahsis_id, plaka, ad_soyad, teslim_km, iade_km giriş kutusu, "İadeyi Tamamla" düğmesi) görünsün.

---

### E-06 – Yakıt Masraf Girişi

| Özellik | Değer |
|---|---|
| **Ekran Kodu** | E-06 |
| **Kullanıcı Rolü** | `Personel` ve `Filo Sorumlusu` |
| **Amaç** | Aktif veya tamamlanmış görev tahsisine ait yakıt fişi bilgilerini sisteme girmek ve fiş geçmişini listelemek. |
| **Veri Sözlüğü Alanları** | `yakit_masraf.masraf_id`, `gorev_tahsis.tahsis_id`, `arac.plaka`, `yakit_masraf.fis_no`, `yakit_masraf.fis_tarihi`, `yakit_masraf.yakit_litre`, `yakit_masraf.tutar_tl`, `yakit_masraf.odeme_turu` |
| **Düğmeler** | `Masraf Kaydet` (birincil), `İptal` (ikincil) |
| **Gittiği Ekranlar** | `E-02 Ana Panel` |

**Google Stitch İstemi (`E-06`):**
> FİLOTA masaüstü web uygulamasının "E-06 Yakıt Masraf Girişi" ekranını tasarla. Aynı sol menü ve üst çubuğu koru. Üst kartta "Yakıt Fişi Ekle" formu olsun: "Görev Tahsisi Seç (tahsis_id - plaka - gidilecek_yer)" açılır listesi, "fis_no", "fis_tarihi", "yakit_litre" (sayısal), "tutar_tl" (TL), "odeme_turu" (Taşıt Tanıma / Şirket Kartı / Nakit) ve sağ altta lacivert "Masraf Kaydet" ile gri "İptal" düğmeleri. Alt kartta "Son Girilen Yakıt Fişleri" tablosu (masraf_id, fis_no, plaka, fis_tarihi, yakit_litre, tutar_tl, odeme_turu) yer alsın.

---

### E-07 – Filo Kullanım ve Maliyet Raporu

| Özellik | Değer |
|---|---|
| **Ekran Kodu** | E-07 |
| **Kullanıcı Rolü** | `Yonetici` ve `Filo Sorumlusu` |
| **Amaç** | Birim ve araç bazlı aylık görev sayısı, kat edilen km, yakıt tüketimi ve geciken iade istisnalarını raporlamak. |
| **Veri Sözlüğü Alanları** | `personel.birim`, `arac.plaka`, `arac.marka_model`, `gorev_tahsis.teslim_km`, `gorev_tahsis.iade_km`, `yakit_masraf.yakit_litre`, `yakit_masraf.tutar_tl`, `arac_talebi.bitis_tarihi` |
| **Düğmeler** | `Raporu Oluştur` (birincil), `CSV / PDF Dışa Aktar` (ikincil) |
| **Gittiği Ekranlar** | `E-02 Ana Panel` |

**Google Stitch İstemi (`E-07`):**
> FİLOTA masaüstü web uygulamasının "E-07 Filo Kullanım ve Maliyet Raporu" ekranını tasarla. Aynı sol menü ve üst çubuğu koru. Üstte filtre çubuğu (Dönem Ay/Yıl seçimi, Birim seçimi, "Raporu Oluştur" birincil düğmesi, "PDF / Excel Dışa Aktar" ikincil düğmesi). Altında iki özet grafik yan yana: solda "Birim Bazlı Yakıt Maliyeti (TL)" çubuk grafiği, sağda "Araç Bazlı Kat Edilen Mesafe (KM)" yatay çubuk grafiği. Onların altında "Birim Kullanım Özeti" tablosu (birim, toplam_gorev_sayisi, toplam_kat_edilen_km, toplam_yakit_litre, toplam_maliyet_tl) ve en altta kırmızı vurgu çerçeveli "İstisnalarla Yönetim: Geciken Araç İadeleri" tablosu (tahsis_id, plaka, kullanan_personel, planlanan_iade_tarihi, tahsis_durumu) bulunsun.

---

### E-08 – Araç Envanter ve Durum Listesi

| Özellik | Değer |
|---|---|
| **Ekran Kodu** | E-08 |
| **Kullanıcı Rolü** | `Filo Sorumlusu` |
| **Amaç** | Kurum filosundaki araçları görüntülemek, yeni araç eklemek veya bakım/müsait durumunu güncellemek. |
| **Veri Sözlüğü Alanları** | `arac.arac_id`, `arac.plaka`, `arac.marka_model`, `arac.yakit_turu`, `arac.guncel_km`, `arac.durum` |
| **Düğmeler** | `Yeni Araç Ekle` (birincil), `Bakıma Al / Müsaite Çek` (satır işlemi), `Tahsis Ekranına Dön` |
| **Gittiği Ekranlar** | `E-05 Araç Tahsis, Teslim ve İade` |

**Google Stitch İstemi (`E-08`):**
> FİLOTA masaüstü web uygulamasının "E-08 Araç Envanter ve Durum Listesi" ekranını tasarla. Aynı sol menü ve üst çubuğu koru. Üstte arama kutusu (plaka veya marka_model ile ara), durum filtresi ("Tümü", "Musait", "Gorevde", "Bakimda") ve sağda "+ Yeni Araç Ekle" lacivert düğmesi yer alsın. Ortada araç envanter tablosu bulunsun; sütunlar: arac_id, plaka, marka_model, yakit_turu, guncel_km (sağa hizalı), durum (yeşil Müsait, mavi Görevde, kırmızı Bakımda rozetleri) ve "Durum Güncelle" işlem düğmeleri. Kurumsal, temiz, yüksek kontrastlı web arayüzü.

---

## 3. Stitch Çıktılarını Projeye Ekleme Adımları

1. [https://stitch.google.com/z](https://stitch.google.com/z) adresini açın ve yukarıdaki **Ortak Tasarım Dili** ile her ekranın **Stitch İstemi**ni sırayla yapıştırın.
2. Üretilen ekranlarda Veri Sözlüğü dışında kalan alan varsa Stitch üzerinde düzenleyip kaldırın; eksik alan varsa ekleyin (ör. `ehliyet_sinifi`, `teslim_km`, `red_nedeni`).
3. İndirdiğiniz/dışa aktardığınız PNG ekran görüntülerini bu `ekranlar/` klasörüne `E-01.png`, `E-02.png`, ..., `E-08.png` adlarıyla kaydedin ve yaptığınız ufak değişiklikleri Sistem Tasarım Dosyası'ndaki **Ek 4: Yapay Zekâ Kullanım Beyanı** tablosuna işleyin.
