# SİSTEM TASARIM DOSYASI
## FİLOTA – Kurumsal Araç Filo Talep, Tahsis ve Masraf Takip Sistemi

---

## 1. Kapak Bilgileri

| Alan | Bilgi |
|---|---|
| **Sistem Adı** | FİLOTA – Kurumsal Araç Filo Talep, Tahsis ve Masraf Takip Sistemi |
| **Kurgusal Kurum** | Marmara Teknik Saha Hizmetleri A.Ş. |
| **Hazırlayan** | Yusuf Görkem Şen |
| **Öğrenci Numarası** | 2501022007 |
| **Ders / Öğretim Elemanı** | Sistem Analizi ve Tasarımı / Tuncay Sevindik |
| **Teslim Tarihi** | 25.12.2026 |
| **Ana Kaynak** | Oya H. Yüregir, *Bilişimde Sistem Analizi ve Tasarımı*, Nobel Kitabevi, 2001 |

---

## 2. Görev Dağılımı Tablosu

Çalışma bireysel proje kapsamında yürütülmüş olup SGYD aşamaları rehberdeki 8 saatlik çalışma dilimlerine göre aşağıdaki şekilde planlanıp tamamlanmıştır:

| Sorumlu Üye | SGYD Aşaması | Üstlenilen Görevler | Planlanan Süre |
|---|---|---|---|
| Yusuf Görkem Şen (`2501022007`) | Aşama 1 – Planlama | Kurumsal kapsam tanımı, Sistem Teklifi, SWOT, KBF, ASA, Gantt | 2,0 saat |
| Yusuf Görkem Şen (`2501022007`) | Aşama 2 – Analiz | Simüle görüşme & anket, İhtiyaç Analizi, İFAD, VAD, VİD, Veri Sözlüğü, Akış Çizelgesi, Karar Tablosu | 2,5 saat |
| Yusuf Görkem Şen (`2501022007`) | Aşama 3 – Tasarım | Ekran Hiyerarşisi, Google Stitch ekran kartları ve istemleri, Rapor Tasarımı, Ekran-Veri Çapraz Listesi | 1,5 saat |
| Yusuf Görkem Şen (`2501022007`) | Aşama 4 – Veritabanı ve Geçiş | 3NF normalizasyon, SQL betikleri, test senaryoları, uygulamaya geçiş stratejisi | 2,0 saat |

---

## 3. Yönetici Özeti

**Marmara Teknik Saha Hizmetleri A.Ş.**, Marmara Bölgesi genelinde endüstriyel tesis bakım, sensör kurulumu ve saha satış hizmetleri yürüten 145 çalışanlı, 16 şirket araçlı bir hizmet işletmesidir. Kurumda günde ortalama 22–30 araç çıkışı ve ayda yaklaşık 180 yakıt fişi işlemi gerçekleşmektedir. Mevcut durumda araç talepleri WhatsApp ve telefonla alınmakta, anahtar teslimleri kâğıt **"Araç Çıkış Defteri"**ne yazılmakta ve aylık maliyetler ay sonunda fişlerden **Excel** tablosuna aktarılmaktadır. Bu yapı; araç çakışmalarına, onaysız çıkışlara, iade gecikmelerinin fark edilememesine ve birim bazlı yakıt maliyetlerinin geç raporlanmasına yol açmaktadır.

Bu projede Sistem Geliştirme Yaşam Döngüsü (SGYD – Yüregir, Bölüm 4) izlenerek yalnızca **kurumsal araç talep, onay, tahsis/iade ve yakıt masraf takibi** iş sürecini kapsayan **FİLOTA** sistemi analiz edilmiş ve tasarlanmıştır. Planlama aşamasında yapılan **Ağırlıklı Sıralama Analizi (ASA)** ve **Net Şimdiki Değer (NŞD)** değerlendirmesi sonucunda, kurum içi web tabanlı özel geliştirme alternatifi (`8,60/10` puan, olasılıklı karar ağacında `+142.500 TL` beklenen NŞD) seçilmiştir.

Analiz aşamasında simüle edilen personel görüşmesi ve 10 kişilik anket bulgularından 10 adet numaralı ihtiyaç (`İ-01`–`İ-10`) türetilmiş; İFAD, Bağlam VAD, 1. Düzey VAD, VİD (5 varlık, 3NF), Veri Sözlüğü, Akış Çizelgesi ve Karar Tablosu birbirleriyle tam dengeli biçimde modellenmiştir. Tasarım aşamasında 8 ekranlı (`E-01`–`E-08`) hiyerarşi, Google Stitch uyumlu ekran kartları, birim/araç bazlı rapor tasarımları ve Ekran–Veri CRUD matrisi hazırlanmıştır. Son aşamada SQLite üzerinde çalışan ilişkisel veritabanı betikleri (`01-tablolar.sql`, `02-ornek-veri.sql`, `03-sorgular.sql`) oluşturulmuş ve akış çizelgesindeki tüm karar dalları 6 test senaryosuyla doğrulanmıştır.

---

## 4. Aşama 1 – Planlama (Kitap Bölüm 5)

### 4.1. Kurgusal Kurumun ve Sorunun Tanımı (Kitap 5.1–5.3)

- **Kurum Adı:** Marmara Teknik Saha Hizmetleri A.Ş.
- **Büyüklük ve İş Hacmi:** 145 çalışan (42 saha teknisyeni, 18 satış/müşteri temsilcisi, 12 bakım personeli ve idari kadro), 16 adet şirket aracı (binek ve hafif ticari). Günde ortalama 22–30 araç çıkış/dönüş işlemi, ayda 480–550 görev ve ~180 yakıt fişi.
- **Mevcut İşleyiş:** Çalışanlar araç talebini birim yöneticisine sözlü veya WhatsApp üzerinden iletmektedir. Filo sorumlusu elindeki kâğıt **"Araç Çıkış Defteri"**ne plaka, isim ve çıkış km bilgisini yazmaktadır. Yakıt fişleri ay sonuna kadar dosyada biriktirilip ay sonunda muhasebe ve filo sorumlusunca Excel'e işlenmektedir.
- **Yaşanan Temel Sorunlar:**
  1. Aynı araca aynı gün için iki farklı birime söz verilmesi (çakışma).
  2. Yönetici onayı netleşmeden anahtar teslimi yapılması ve ret gerekçelerinin kayıt altına alınamaması.
  3. Görev bitiş tarihi geçtiği halde iade edilmeyen araçların veya açık görevlerin anlık görülememesi.
  4. Çıkış/dönüş kilometre farkları ile yakıt fişlerinin eşleştirilememesi nedeniyle birim bazlı maliyet raporlarının 10–12 gün gecikmesi.

### 4.2. Sistem Teklifi (Kitap Çizelge 5.1)

| Bileşen | Tanım |
|---|---|
| **Sistemin Amacı** | Araç talep, birim yöneticisi onayı, müsait araç tahsisi, teslim/iade km kaydı ve yakıt masraflarının tek bir web tabanlı veritabanında yönetilmesi; birim ve araç bazlı anlık maliyet ve istisna raporlarının üretilmesi. |
| **Kapsam İçi Konular** | Personel ve araç kayıt yönetimi; araç talebi oluşturma; yönetici onay/ret iş akışı; açık tahsis ve araç müsaitlik kontrolü; teslim/iade km kaydı; yakıt fişi girişi; aylık birim/araç maliyet ve geciken iade raporları. |
| **Kapsam Dışı Konular** | Araç GPS/telemetri canlı harita takibi, periyodik sigorta/muayene muhasebe entegrasyonu, resmi e-fatura kesimi, sürücü bordro/harcırah hesaplamaları. |
| **Kullanıcı Rolleri** | **1. Talep Eden Personel (`Personel`):** Talep oluşturur, durumunu izler, görev yakıt fişini girer.<br>**2. Birim Yöneticisi (`Yonetici`):** Birim taleplerini onaylar/reddeder, birim maliyet raporlarını izler.<br>**3. Filo Sorumlusu (`Filo Sorumlusu`):** Onaylı taleplere müsait araç atar, teslim/iade km kaydını tutar, envanter ve filo raporlarını yönetir. |

**Altı Boyutlu Yapılabilirlik (Fizibilite – Kitap 5.3d):**
- *Teknik Olabilirlik:* Standart web arayüzü ve ilişkisel SQL veritabanı (SQLite/PostgreSQL) mevcut şirket sunucusunda ek lisans gerektirmeden çalışabilir.
- *Finansal Olabilirlik:* Geliştirme maliyeti yaklaşık `120.000 TL` olup yıllık yakıt/zaman tasarrufuyla 1 yıl içinde geri dönmektedir.
- *Finansal Olmayan Olabilirlik:* Denetim izlenebilirliği, çalışan memnuniyeti ve çakışma stresinin azalması sağlanır.
- *İşletimsel Olabilirlik:* 3 temel role sahip sade arayüzler mevcut bilgisayar okuryazarlığıyla 1 saatlik eğitimle kullanılabilir.
- *Zamansal Olabilirlik:* Analiz, tasarım ve prototip veritabanı kurulumu ders dönemi takvimi (8 saat) içinde tamamlanabilir.
- *Hukuksal Olabilirlik:* Kişisel veriler yalnızca kurumsal sicil, iş e-postası ve ehliyet sınıfı ile sınırlı olup KVKK ilkesiyle uyumludur.

### 4.3. SWOT Analizi (Kitap 5.4.4, Şekil 5.4)

| İç Faktörler | Dış Faktörler |
|---|---|
| **Güçlü Yanlar (Strengths):**<br>• Kurum içi 16 araçlık yönetilebilir filo ölçeği.<br>• Tüm çalışanların şirket e-postası ve temel bilgisayar/web kullanım alışkanlığı.<br>• Üst yönetimin maliyet şeffaflığı talebi ve desteği. | **Fırsatlar (Opportunities):**<br>• Açık kaynaklı web ve SQL teknolojilerinin düşük kurulum maliyeti.<br>• Birim bazlı yakıt verimliliği takibiyle %10–15 yakıt tasarrufu potansiyeli.<br>• İleride taşıt tanıma API'si ile otomatik fiş aktarımına açık mimari. |
| **Zayıf Yanlar (Weaknesses):**<br>• Kâğıt defter ve WhatsApp alışkanlığı nedeniyle değişime direnç riski.<br>• Mevcut Excel verilerinin dağınık ve standart dışı olması.<br>• Kurum içi tam zamanlı ayrı bir DBA kadrosu bulunmaması. | **Tehditler (Threats):**<br>• Akaryakıt fiyatlarındaki dalgalanmaların bütçe sapmalarını büyütmesi.<br>• Saha personelinin yoğun tempoda fiş girişini geciktirme olasılığı.<br>• Veri gizliliği ve yetkisiz erişim riskleri. |

### 4.4. Kritik Başarı Faktörleri – KBF (Kitap 5.4.1, Çizelge 5.2)

| Kritik Başarı Faktörü | Ana Kararlar | Bilgi İhtiyaçları | Performans Ölçütleri |
|---|---|---|---|
| **1. Çakışmasız ve Kontrollü Araç Tahsisi** | Onaylı taleplere hangi araç atanmalı, açık görevi olan personele araç verilmeli mi? | Anlık araç durumları (`Musait`/`Gorevde`/`Bakimda`), personelin açık tahsis sayısı | Çakışan tahsis sayısı (`0` hedefi); onay sonrası araç atama süresi (`< 15 dk`) |
| **2. Onay Sürecinde Hız ve İzlenebilirlik** | Talep edilen görev gerçekten gerekli mi, hangi gerekçeyle reddedildi? | Talep amacı, tarih aralığı, birim bütçe/kullanım durumu | Ortalama yönetici onay yanıt süresi (`< 2 saat`); kayıtsız/onaysız araç çıkış oranı (`%0`) |
| **3. Yakıt ve Kilometre Maliyet Şeffaflığı** | Hangi birim ve hangi araç aylık en yüksek maliyeti oluşturuyor, geciken iade var mı? | Araç teslim-iade km farkları, yakıt litre/tutar fişleri, planlanan bitiş tarihleri | Aylık rapor hazırlama süresi (`10 günden < 5 dakikaya`); zamanında iade oranı (`>= %95`) |

### 4.5. Ağırlıklı Sıralama Analizi – ASA (Kitap 5.4.10, Çizelge 5.3)

Değerlendirme kriterleri ve ağırlıkları; kurumun kısıtlı bütçesi (Maliyet `0,25`), tüm 3 rolün ihtiyacını karşılama zorunluluğu (İhtiyaç Karşılama `0,35`), saha personelinin hızlı adapte olması (Kullanım Kolaylığı `0,25`) ve hızlı devreye alma gereksinimi (Uygulama Süresi `0,15`) dikkate alınarak belirlenmiştir. Ağırlıklar toplamı `1,00` (%100)'dür.

| Değerlendirme Kriteri | Ağırlık | Hazır Paket Program (Puan 1–10) | Hazır Paket Ağırlıklı | Özel Geliştirme Web – FİLOTA (Puan 1–10) | Özel Geliştirme Ağırlıklı | Mevcut Excel'i İyileştirme (Puan 1–10) | Excel İyileştirme Ağırlıklı |
|---|---|---|---|---|---|---|---|
| 1. Kurum İhtiyaçlarını Karşılama | `0,35` | 7 | 2,45 | 9 | 3,15 | 4 | 1,40 |
| 2. Toplam Maliyet Uygunluğu | `0,25` | 5 | 1,25 | 8 | 2,00 | 9 | 2,25 |
| 3. Kullanım Kolaylığı ve Arayüz | `0,25` | 6 | 1,50 | 9 | 2,25 | 5 | 1,25 |
| 4. Devreye Alma Süresi | `0,15` | 8 | 1,20 | 8 | 1,20 | 9 | 1,35 |
| **TOPLAM PUAN** | **`1,00`** | — | **6,40** | — | **8,60** | — | **6,25** |

**Seçilen Alternatif:** En yüksek toplam puanı (`8,60`) alan **Özel Geliştirme Web Sistemi (FİLOTA)** seçilmiştir.

### 4.6. Başabaş Noktası ve Net Şimdiki Değer Özeti (Seçmeli – Kitap 5.4.11–5.4.12)

İlk yatırım maliyeti `120.000 TL`, yıllık bakım/işletim gideri `18.000 TL`, hata/yakıt kaçağı ve zaman tasarrufundan elde edilen yıllık beklenen fayda `165.000 TL` ve iskonto oranı `%15` alındığında:
- `Yıl 0`: `-120.000 TL`
- `Yıl 1 Net Fayda`: `(165.000 - 18.000) / (1,15)^1 = +127.826 TL`
- `Yıl 2 Net Fayda`: `(165.000 - 18.000) / (1,15)^2 = +111.153 TL`
- **2 Yıllık Net Şimdiki Değer (NŞD):** `+118.979 TL > 0` (proje ekonomik olarak kabul edilir; başabaş noktası yaklaşık **10. ayda** yakalanmaktadır).

### 4.7. Proje Takvimi (Kitap 5.4.14, Çizelge 5.6)

Proje takvimi [01-gantt.mmd](../diyagramlar/01-gantt.mmd) dosyasında Mermaid `gantt` notasyonuyla modellenmiştir:

```mermaid
gantt
    title FİLOTA Proje Takvimi (Toplam 8 Saat)
    dateFormat YYYY-MM-DD HH:mm
    axisFormat %d.%m %H:%M

    section Oturum 1 – 18.12.2026 (2 saat)
    Konu onayı ve kurumsal kapsam tanımı         :p1, 2026-12-18 13:00, 30m
    Sistem teklifi, SWOT, KBF, ASA, Gantt        :p2, after p1, 90m

    section Ders Dışı Çalışma – 18–24.12.2026 (4 saat)
    Simüle görüşme, anket ve ihtiyaç analizi     :a1, 2026-12-21 13:00, 45m
    İFAD, VAD, VİD, veri sözlüğü ve akış çizelgesi :a2, after a1, 105m
    Ekran hiyerarşisi ve Stitch ekran istemleri  :t1, after a2, 60m
    CREATE TABLE ve fiziksel veritabanı betiği   :t2, after t1, 30m

    section Oturum 2 – 25.12.2026 (2 saat)
    Örnek veri, SQL sorguları ve karar dalı testi :u1, 2026-12-25 13:00, 45m
    Sistem Tasarım Dosyası birleştirme ve kontrol :u2, after u1, 30m
    Sunum ve değerlendirme                       :u3, after u2, 45m
```

*Açıklama:* Bu Gantt diyagramı, 18.12.2026 – 25.12.2026 tarihleri arasındaki 2'şer saatlik ders oturumları ile 4 saatlik ders dışı çalışmanın bağımlılık sırasını ve toplam 8 saatlik iş kırılımını göstermektedir.

---

## 5. Aşama 2 – Analiz (Kitap Bölüm 6)

### 5.1. Veri Toplama Özeti (Simülasyon)

Veri toplama çalışmaları Kitap Bölüm 6.4.1'deki kurallara göre hazırlanmış iki simüle teknikle yürütülmüştür (tam dökümler **Ek 1** ve **Ek 2**'dedir):
- **Simüle Birebir Görüşme (Çizelge 6.3):** Filo Sorumlusu **Canan Çelik** (6 yıllık kıdem) ile yapılan görüşmede WhatsApp kaynaklı talep kayıpları, aynı kişiye açık görevi varken ikinci araç verilmesi, kâğıt defterde km okunamaması ve aylık yakıt fişlerinin geç toplanması sorunları tespit edilmiştir.
- **Simüle Anket (Çizelge 6.5):** 8 kapalı uçlu sorudan oluşan anket 10 farklı kurgusal çalışana (6 saha/satış personeli, 3 birim yöneticisi, 1 filo sorumlusu) uygulanmıştır. Katılımcıların %90'ı araç müsaitlik durumunun anlık görünmemesini "sık/her zaman" yaşanan sorun olarak işaretlemiştir.
- **Belge İnceleme (Çizelge 6.8):** Mevcut kâğıt **"Araç Çıkış Defteri"** incelenmiş; `birim`, `talep onaylayan`, `teslim/iade km` ve `yakıt fiş no` alanlarının eksik veya tutarsız tutulduğu saptanmıştır.

| Defter Satırı (Örnek Mevcut Kayıt) | Saptanan Eksiklik / Tutarsızlık | Yeni Sistemdeki Karşılığı (`FİLOTA`) |
|---|---|---|
| `14.12 / 34MTH106 / Ahmet / Corlu` | Yönetici onayı yok, dönüş km boş, yakıt fişi ayrı poşette | `arac_talebi` (`onaylayan_id`), `gorev_tahsis` (`iade_km`), `yakit_masraf` |
| `16.12 / 34MTH102 / Burak / İzmit` | Personelin önceki görevi kapanmadan yeni anahtar verilmiş | `06-akis-cizelgesi.mmd` Karar `C2` (Açık tahsis kontrolü) |
| `17.12 / 34MTH105 / Satış / Bursa` | Araç bakıma alındığı halde defterde müsait sanılmış | `arac.durum` (`Musait` / `Gorevde` / `Bakimda`) anlık kontrolü |

### 5.2. İhtiyaç Analizi Raporu (Kitap 6.4.1, Çizelge 6.2 & Şekil 10.2)

| İhtiyaç No | İhtiyaç Tanımı | Kaynağı | Öncelik (Şekil 10.2) |
|---|---|---|---|
| **İ-01** | Çalışanların gidilecek yer, amaç ve tarih aralığı girerek sistem üzerinden araç talebi oluşturabilmesi | Görüşme (Soru 3, 5) & Anket S1 (%90) | Zorunlu |
| **İ-02** | Birim yöneticisinin kendisine bağlı talepleri görüntüleyip onaylaması veya ret gerekçesi (`red_nedeni`) yazarak reddetmesi | Görüşme (Soru 4) & Anket S3 (%80) | Zorunlu |
| **İ-03** | Yalnızca `Onaylandi` durumundaki taleplere araç tahsis edilebilmesi | Görüşme (Soru 4, 8) | Zorunlu |
| **İ-04** | Açık (`Acik`) görev tahsisi bulunan bir personele yeni araç tahsisinin sistemce engellenmesi | Görüşme (Soru 7) & Anket S5 (%70) | Zorunlu |
| **İ-05** | Araçların anlık durumunun (`Musait`, `Gorevde`, `Bakimda`) izlenmesi ve sadece müsait araçların tahsis edilebilmesi | Görüşme (Soru 2) & Anket S2 (%90) | Zorunlu |
| **İ-06** | Araç tesliminde başlangıç km (`teslim_km`) ve iadesinde dönüş km (`iade_km >= teslim_km`) kontrolüyle araç `guncel_km` alanının güncellenmesi | Görüşme (Soru 6) & Belge İnceleme | Zorunlu |
| **İ-07** | Yakıt fişlerinin (`fis_no`, `yakit_litre`, `tutar_tl`, `odeme_turu`) doğrudan ilgili görev tahsisine bağlanması | Görüşme (Soru 9) & Anket S6 (%80) | Zorunlu |
| **İ-08** | Birim ve araç bazında aylık görev sayısı, toplam km ve yakıt maliyetinin raporlanması | Görüşme (Soru 10) & Anket S7 (%90) | Zorunlu |
| **İ-09** | Planlanan bitiş tarihini geçtiği halde iade edilmemiş araçların İstisna Raporu olarak listelenmesi | Görüşme (Soru 7) & Anket S4 (%70) | Arzu Edilen |
| **İ-10** | Bitiş tarihinin başlangıç tarihinden önce girilmesinin ve negatif yakıt/tutar girişinin engellenmesi | Belge İnceleme & Anket S8 | Zorunlu |

### 5.3. İş Fonksiyonları Ayrıştırma Diyagramı – İFAD (Kitap 6.4.2, Şekil 6.4)

Dosya: [02-ifad.mmd](../diyagramlar/02-ifad.mmd)

```mermaid
flowchart TD
    K[FİLOTA - Kurumsal Filo Yönetim Sistemi]
    K --> F1[1. Talep ve Onay İşlemleri]
    K --> F2[2. Araç Tahsis ve Teslim-İade İşlemleri]
    K --> F3[3. Yakıt ve Masraf Yönetimi]
    K --> F4[4. İzleme ve Raporlama]

    F1 --> F11[1.1 Araç Talebi Oluşturma]
    F1 --> F12[1.2 Yönetici Onay ve Ret İşlemi]
    F1 --> F13[1.3 Talep Durumu İzleme]

    F2 --> F21[2.1 Müsait Araç Kontrolü ve Atama]
    F2 --> F22[2.2 Araç Teslim ve Çıkış KM Kaydı]
    F2 --> F23[2.3 Araç İade ve Dönüş KM Güncelleme]

    F3 --> F31[3.1 Yakıt Fişi Girişi]
    F3 --> F32[3.2 Masraf Doğrulama ve Eşleştirme]

    F4 --> F41[4.1 Aylık Kullanım ve Maliyet Raporu]
    F4 --> F42[4.2 İstisna Raporu - Geciken ve Yüksek Tüketim]
```

*Açıklama:* Bu İFAD diyagramı, sistemin "nasıl" değil "ne" yaptığını 3 hiyerarşik düzeyde (0., 1. ve 2. seviye) ayrıştırarak 4 ana iş fonksiyonunu göstermektedir. Diyagramdaki 1. seviye fonksiyonlar, 1. düzey VAD süreçlerinin temelini oluşturur ve **`İ-01` – `İ-09`** numaralı ihtiyaçları kapsar.

### 5.4. Veri Akış Diyagramları – VAD (Kitap 6.4.3, Şekil 6.5)

#### Bağlam Diyagramı (0. Düzey)
Dosya: [03-vad-baglam.mmd](../diyagramlar/03-vad-baglam.mmd)

```mermaid
flowchart LR
    Personel[Talep Eden Personel]
    Yonetici[Birim Yöneticisi]
    FiloSorumlusu[Filo Sorumlusu]
    S0((0<br/>FİLOTA<br/>Filo Yönetim Sistemi))

    Personel -- "araç talep formu, yakıt fişi bilgisi" --> S0
    S0 -- "talep onay durumu, tahsis ve araç bilgisi" --> Personel

    Yonetici -- "talep onay / ret kararı" --> S0
    S0 -- "onay bekleyen talepler, birim maliyet raporu" --> Yonetici

    FiloSorumlusu -- "araç tanımı, teslim/iade km kaydı" --> S0
    S0 -- "onaylı talep listesi, aylık filo ve istisna raporu" --> FiloSorumlusu
```

*Açıklama:* Bağlam diyagramı sistem sınırlarını çizerek FİLOTA'nın 3 dış varlık (`Talep Eden Personel`, `Birim Yöneticisi`, `Filo Sorumlusu`) ile olan tüm giriş ve çıkış veri akışlarını özetlemektedir. Karşıladığı ihtiyaçlar: **`İ-01`, `İ-02`, `İ-05`, `İ-07`, `İ-08`, `İ-09`**.

#### 1. Düzey Veri Akış Diyagramı
Dosya: [04-vad-duzey1.mmd](../diyagramlar/04-vad-duzey1.mmd)

```mermaid
flowchart LR
    Personel[Talep Eden Personel]
    Yonetici[Birim Yöneticisi]
    FiloSorumlusu[Filo Sorumlusu]

    P1([1.0 Talep ve Onay Yönetimi])
    P2([2.0 Araç Tahsis ve Teslim-İade])
    P3([3.0 Yakıt ve Masraf Kaydı])
    P4([4.0 İzleme ve Raporlama])

    D1[(D1 Personel)]
    D2[(D2 Araçlar)]
    D3[(D3 Araç Talepleri)]
    D4[(D4 Görev Tahsisleri)]
    D5[(D5 Yakıt Masrafları)]

    Personel -- "araç talep formu" --> P1
    D1 -- "personel ve yetki bilgisi" --> P1
    P1 -- "yeni talep kaydı" --> D3
    P1 -- "onay bekleyen talepler" --> Yonetici
    Yonetici -- "talep onay / ret kararı" --> P1
    P1 -- "güncel talep durumu" --> D3
    P1 -- "talep onay durumu" --> Personel

    D3 -- "onaylı talep listesi" --> P2
    P2 -- "onaylı talep listesi" --> FiloSorumlusu
    FiloSorumlusu -- "araç tanımı, teslim/iade km kaydı" --> P2
    D2 -- "müsait araç bilgisi" --> P2
    D4 -- "açık tahsis kontrolü" --> P2
    P2 -- "tahsis ve iade kaydı" --> D4
    P2 -- "araç durum ve km güncelleme" --> D2
    P2 -- "talep durum güncelleme" --> D3
    P2 -- "tahsis ve araç bilgisi" --> Personel

    Personel -- "yakıt fişi bilgisi" --> P3
    D4 -- "aktif tahsis bilgisi" --> P3
    P3 -- "yakıt masraf kaydı" --> D5

    D1 -- "birim bilgisi" --> P4
    D2 -- "araç ve km bilgisi" --> P4
    D3 -- "talep geçmişi" --> P4
    D4 -- "tahsis ve km farkı" --> P4
    D5 -- "masraf tutarları" --> P4
    P4 -- "birim maliyet raporu" --> Yonetici
    P4 -- "aylık filo ve istisna raporu" --> FiloSorumlusu
```

*Açıklama ve Tutarlılık:* 1. düzey VAD, bağlam diyagramıyla aynı 3 dış varlığı ve tüm giriş/çıkış akışlarını birebir denge kuralına uygun şekilde içerir. Dört sürecin tamamı (`1.0`–`4.0`) İFAD'daki 1. seviye fonksiyonlara, beş veri deposu (`D1`–`D5`) ise VİD'deki 5 varlığa karşılık gelir; tüm ihtiyaçları (**`İ-01`–`İ-10`**) kapsar.

### 5.5. Varlık İlişki Diyagramı – VİD (Kitap 6.4.4, Şekil 6.6) ve Veri Sözlüğü (Şekil 6.7)

Dosya: [05-er-diyagrami.mmd](../diyagramlar/05-er-diyagrami.mmd)

> **Notasyon Eşlemesi:** Ders kitabındaki Şekil 6.6'da kullanılan Chen notasyonundaki `1` ucu bu diyagramda `||` (zorunlu bir) veya `|o` (isteğe bağlı bir) ile, `çok` ucu ise `o{` / `|{` kaz ayağı (crow's foot) sembolüyle eşleştirilmiştir. Tüm ilişkiler bire-çok veya bire-sıfır/bir biçimindedir; çoka-çok ilişki bırakılmamıştır.

```mermaid
erDiagram
    PERSONEL ||--o{ ARAC_TALEBI : "talep olusturur"
    PERSONEL ||--o{ ARAC_TALEBI : "onaylar"
    ARAC_TALEBI ||--o| GOREV_TAHSIS : "tahsis edilir"
    ARAC ||--o{ GOREV_TAHSIS : "gorevlendirilir"
    PERSONEL ||--o{ GOREV_TAHSIS : "teslim eder"
    GOREV_TAHSIS ||--o{ YAKIT_MASRAF : "masraf icerir"

    PERSONEL {
        int personel_id PK
        string sicil_no UK
        string ad_soyad
        string birim
        string eposta UK
        string rol
        string ehliyet_sinifi
        int aktif_mi
    }

    ARAC {
        int arac_id PK
        string plaka UK
        string marka_model
        string yakit_turu
        int guncel_km
        string durum
    }

    ARAC_TALEBI {
        int talep_id PK
        int personel_id FK
        string gidilecek_yer
        string gorev_amaci
        date baslangic_tarihi
        date bitis_tarihi
        string durum
        int onaylayan_id FK
        string red_nedeni
        date talep_tarihi
    }

    GOREV_TAHSIS {
        int tahsis_id PK
        int talep_id FK
        int arac_id FK
        int teslim_eden_id FK
        int teslim_km
        int iade_km
        date teslim_tarihi
        date iade_tarihi
        string tahsis_durumu
    }

    YAKIT_MASRAF {
        int masraf_id PK
        int tahsis_id FK
        string fis_no UK
        date fis_tarihi
        decimal yakit_litre
        decimal tutar_tl
        string odeme_turu
    }
```

*Açıklama:* VİD, sistemin 5 temel veri varlığını (`PERSONEL`, `ARAC`, `ARAC_TALEBI`, `GOREV_TAHSIS`, `YAKIT_MASRAF`) ve aralarındaki anahtar bağlantılarını göstermektedir. Bir talebin yalnızca bir tahsise dönüşebilmesi (`talep_id` UNIQUE FK) çifte araç atamasını engeller; **`İ-01`–`İ-08`** ihtiyaçlarını destekler.

#### Veri Sözlüğü (Kitap Şekil 6.7 Formatı)
*(Alan Tipleri: **S** = Sayısal, **A** = Alfabetik, **AS** = Alfasayısal, **T** = Tarih; **E** = Evet, **H** = Hayır)*

**Varlık 1: `personel`** *(Min: 50, Maks: 300, Aylık İlave: ~5, İptal/Pasif: ~2)*

| Veri Elemanı | Alan Tipi | Uzunluk | Ondalık | Zorunlu | Geçerlilik Kuralı / Kısıt | Varsayılan |
|---|---|---|---|---|---|---|
| `* personel_id` | S | 6 | — | E | `PRIMARY KEY`, > 0 | Otomatik |
| `sicil_no` | AS | 10 | — | E | `UNIQUE`, format `MTH-xxx` | — |
| `ad_soyad` | A | 60 | — | E | Boş olamaz | — |
| `birim` | A | 40 | — | E | `IN ('Saha Operasyon','Satis','Bakim','Idari Isler','Filo Yonetimi')` | — |
| `eposta` | AS | 80 | — | E | `UNIQUE`, geçerli e-posta | — |
| `rol` | A | 20 | — | E | `IN ('Personel','Yonetici','Filo Sorumlusu')` | — |
| `ehliyet_sinifi` | A | 5 | — | E | `IN ('B','BE','C','D')` | — |
| `aktif_mi` | S | 1 | — | E | `CHECK (aktif_mi IN (0, 1))` | `1` |

**Varlık 2: `arac`** *(Min: 10, Maks: 50, Aylık İlave: ~1)*

| Veri Elemanı | Alan Tipi | Uzunluk | Ondalık | Zorunlu | Geçerlilik Kuralı / Kısıt | Varsayılan |
|---|---|---|---|---|---|---|
| `* arac_id` | S | 6 | — | E | `PRIMARY KEY` | Otomatik |
| `plaka` | AS | 12 | — | E | `UNIQUE` | — |
| `marka_model` | AS | 50 | — | E | Boş olamaz | — |
| `yakit_turu` | A | 15 | — | E | `IN ('Dizel','Benzin','Hibrit','Elektrik')` | — |
| `guncel_km` | S | 8 | — | E | `CHECK (guncel_km >= 0)` | — |
| `durum` | A | 20 | — | E | `IN ('Musait','Gorevde','Bakimda')` | `'Musait'` |

**Varlık 3: `arac_talebi`** *(Min: 100, Maks: 10.000, Aylık İlave: ~500)*

| Veri Elemanı | Alan Tipi | Uzunluk | Ondalık | Zorunlu | Geçerlilik Kuralı / Kısıt | Varsayılan |
|---|---|---|---|---|---|---|
| `* talep_id` | S | 8 | — | E | `PRIMARY KEY` | Otomatik |
| `** personel_id` | S | 6 | — | E | `FOREIGN KEY -> personel(personel_id)` | — |
| `gidilecek_yer` | AS | 100 | — | E | Boş olamaz | — |
| `gorev_amaci` | AS | 150 | — | E | Boş olamaz | — |
| `baslangic_tarihi` | T | 10 | — | E | `YYYY-AA-GG` | — |
| `bitis_tarihi` | T | 10 | — | E | `CHECK (bitis_tarihi >= baslangic_tarihi)` | — |
| `durum` | A | 20 | — | E | `IN ('Beklemede','Onaylandi','Reddedildi','Tahsis Edildi','Tamamlandi')` | `'Beklemede'` |
| `** onaylayan_id` | S | 6 | — | H | `FOREIGN KEY -> personel(personel_id)` | `NULL` |
| `red_nedeni` | AS | 150 | — | H | Durum `Reddedildi` ise doldurulur | `NULL` |
| `talep_tarihi` | T | 10 | — | E | `YYYY-AA-GG` | Bugün |

**Varlık 4: `gorev_tahsis`** *(Min: 100, Maks: 10.000, Aylık İlave: ~480)*

| Veri Elemanı | Alan Tipi | Uzunluk | Ondalık | Zorunlu | Geçerlilik Kuralı / Kısıt | Varsayılan |
|---|---|---|---|---|---|---|
| `* tahsis_id` | S | 8 | — | E | `PRIMARY KEY` | Otomatik |
| `** talep_id` | S | 8 | — | E | `UNIQUE`, `FOREIGN KEY -> arac_talebi(talep_id)` | — |
| `** arac_id` | S | 6 | — | E | `FOREIGN KEY -> arac(arac_id)` | — |
| `** teslim_eden_id` | S | 6 | — | E | `FOREIGN KEY -> personel(personel_id)` | — |
| `teslim_km` | S | 8 | — | E | `CHECK (teslim_km >= 0)` | — |
| `iade_km` | S | 8 | — | H | `CHECK (iade_km IS NULL OR iade_km >= teslim_km)` | `NULL` |
| `teslim_tarihi` | T | 10 | — | E | `YYYY-AA-GG` | — |
| `iade_tarihi` | T | 10 | — | H | `CHECK (iade_tarihi IS NULL OR iade_tarihi >= teslim_tarihi)` | `NULL` |
| `tahsis_durumu` | A | 20 | — | E | `IN ('Acik','Iade Edildi')` | `'Acik'` |

**Varlık 5: `yakit_masraf`** *(Min: 50, Maks: 5.000, Aylık İlave: ~180)*

| Veri Elemanı | Alan Tipi | Uzunluk | Ondalık | Zorunlu | Geçerlilik Kuralı / Kısıt | Varsayılan |
|---|---|---|---|---|---|---|
| `* masraf_id` | S | 8 | — | E | `PRIMARY KEY` | Otomatik |
| `** tahsis_id` | S | 8 | — | E | `FOREIGN KEY -> gorev_tahsis(tahsis_id)` | — |
| `fis_no` | AS | 20 | — | E | `UNIQUE` | — |
| `fis_tarihi` | T | 10 | — | E | `YYYY-AA-GG` | — |
| `yakit_litre` | S | 6 | 2 | E | `CHECK (yakit_litre > 0)` | — |
| `tutar_tl` | S | 10 | 2 | E | `CHECK (tutar_tl > 0)` | — |
| `odeme_turu` | A | 20 | — | E | `IN ('Sirket Karti','Tasit Tanima','Nakit')` | — |

### 5.6. Akış Çizelgesi – Kritik Süreç: Araç Tahsis ve Teslim (Kitap 6.4.7, Şekil 6.11)

Dosya: [06-akis-cizelgesi.mmd](../diyagramlar/06-akis-cizelgesi.mmd)

```mermaid
flowchart TD
    A([Başla]) --> B[/Talep No ve Araç Seçimi Gir/]
    B --> C1{Talep durumu<br/>Onaylandı mı?}
    C1 -- Hayır --> X1[/Hata: Talep henüz onaylanmamış/] --> Z([Bitir])
    C1 -- Evet --> C2{Personelin açık<br/>tahsisi var mı?}
    C2 -- Evet --> X2[/Uyarı: Açık araç iade edilmeden yeni tahsis yapılamaz/] --> Z
    C2 -- Hayır --> C3{Seçilen aracın<br/>durumu Müsait mi?}
    C3 -- Hayır --> X3[/Uyarı: Seçilen araç görevde veya bakımda/] --> Z
    C3 -- Evet --> F[GOREV_TAHSIS kaydı oluştur<br/>ARAC.durum = Görevde<br/>ARAC_TALEBI.durum = Tahsis Edildi]
    F --> G[/Araç Teslim Formu Yazdır/] --> Z
```

*Açıklama:* Bu akış çizelgesi, Filo Sorumlusunun onaylı bir talebe araç atarken izlediği 3 karar düğümlü (`C1`, `C2`, `C3`) algoritmayı tanımlar. Her karar dalı Aşama 4'teki test senaryolarıyla (`T-01`–`T-04`) doğrulanmıştır; **`İ-03`, `İ-04`, `İ-05`, `İ-06`** numaralı ihtiyaçları karşılar.

### 5.7. Karar Tablosu (Kitap 6.4.13, Şekil 6.18)

Aşağıdaki Karar Tablosu, `2.1 Müsait Araç Kontrolü ve Atama` iş kuralının 3 koşul (`2^3 = 8` kural sütunu) altındaki davranışını göstermektedir:

| KOŞULLAR | K1 | K2 | K3 | K4 | K5 | K6 | K7 | K8 |
|---|---|---|---|---|---|---|---|---|
| 1. Talep durumu = `Onaylandi` | E | E | E | E | H | H | H | H |
| 2. Personelin açık (`Acik`) tahsisi yok | E | E | H | H | E | E | H | H |
| 3. Seçilen araç durumu = `Musait` | E | H | E | H | E | H | E | H |
| **EYLEMLER** | | | | | | | | |
| 1. `GOREV_TAHSIS` oluştur ve aracı `Gorevde` yap | X | | | | | | | |
| 2. Uyarı: Seçilen araç müsait değil | | X | | | | | | |
| 3. Uyarı: Personelin açık tahsisi mevcut | | | X | X | | | | |
| 4. Hata: Talep onaylı değil (tahsis engellenir) | | | | | X | X | X | X |

---

## 6. Aşama 3 – Tasarım (Kitap Bölüm 7)

### 6.1. Ekran Hiyerarşi Diyagramı (Kitap 7.4.1, Şekil 7.3)

Dosya: [07-ekran-hiyerarsi.mmd](../diyagramlar/07-ekran-hiyerarsi.mmd)

```mermaid
flowchart TD
    E01[E-01 Sistem Girişi] --> E02[E-02 Ana Panel - Gösterge Tablosu]
    E02 --> E03[E-03 Yeni Araç Talebi ve Taleplerim]
    E02 --> E04[E-04 Talep Onay Yönetimi]
    E02 --> E05[E-05 Araç Tahsis, Teslim ve İade]
    E02 --> E06[E-06 Yakıt Masraf Girişi]
    E02 --> E07[E-07 Filo Kullanım ve Maliyet Raporu]
    E05 --> E08[E-08 Araç Envanter ve Durum Listesi]
```

*Açıklama:* Ekran Hiyerarşisi, Google Stitch tasarımına geçmeden önce sistemdeki tüm menü ve ekran geçişlerini `E-01`–`E-08` kodlarıyla belirler. Üç kullanıcı rolünün her biri için en az bir ekran atanmıştır ve **`İ-01`–`İ-09`** ihtiyaçlarına karşılık gelir.

### 6.2. Ekran Tasarımları ve Google Stitch İstemleri (Kitap 7.3, Çizelge 7.10)

Kitaptaki web tasarımı ipuçlarına (Çizelge 7.10: tutarlı menü, farklı ekran çözünürlüklerine uyum, her sayfada bulunulan yeri bildiren başlık, okunabilir yazı ve sade renkler) uygun ortak bir tasarım dili belirlenmiştir:
- **Ortak Tasarım Dili:** Masaüstü Web (`1440x900`), sabit sol menü (`#1E3A8A` kurumsal lacivert), açık gri zemin (`#F8FAFC`), beyaz kartlar (`#FFFFFF`), `Inter` yazı tipi, renk kodlu durum rozetleri.

Her ekranın tanım kartı ve doğrudan [https://stitch.google.com/z](https://stitch.google.com/z) üzerinde kullanılacak hazır Stitch istemleri [ekranlar/stitch-istemleri.md](../ekranlar/stitch-istemleri.md) dosyasında ve **Ek 3**'te eksiksiz verilmiştir:
- **E-01 Sistem Girişi:** Tüm roller (`eposta`, şifre).
- **E-02 Ana Panel:** Tüm roller (araç durum özetleri, bekleyen talepler, gecikme uyarısı).
- **E-03 Yeni Araç Talebi ve Taleplerim:** `Personel` rolü (`gidilecek_yer`, `gorev_amaci`, `baslangic_tarihi`, `bitis_tarihi`).
- **E-04 Talep Onay Yönetimi:** `Yonetici` rolü (`Onayla`, `Reddet`, `red_nedeni`).
- **E-05 Araç Tahsis, Teslim ve İade:** `Filo Sorumlusu` rolü (`talep_id`, `arac_id`, `teslim_km`, `iade_km`, `tahsis_durumu`).
- **E-06 Yakıt Masraf Girişi:** `Personel` ve `Filo Sorumlusu` (`tahsis_id`, `fis_no`, `fis_tarihi`, `yakit_litre`, `tutar_tl`, `odeme_turu`).
- **E-07 Filo Kullanım ve Maliyet Raporu:** `Yonetici` ve `Filo Sorumlusu` (birim/araç raporları + geciken iadeler istisna listesi).
- **E-08 Araç Envanter ve Durum Listesi:** `Filo Sorumlusu` (`plaka`, `marka_model`, `yakit_turu`, `guncel_km`, `durum`).

### 6.3. Rapor Tasarımı (Kitap Çizelge 7.2, Çizelge 7.12 & Şekil 7.5)

Çizelge 7.2'deki Rapor Yaratma Kuralları'na göre tasarlanan **E-07 Aylık Birim ve Araç Filo Kullanım / Maliyet Raporu**:
- **Amacı ve Kullanıcısı:** Birim bazlı yakıt harcamalarını, kat edilen km'leri ve geciken araç iadelerini takip etmek; kullanıcıları `Yonetici` ve `Filo Sorumlusu`.
- **Sıklığı ve Sorumlusu:** Aylık periyodik + anlık sorgulanabilir; sorumlusu Filo Sorumlusu (`Canan Çelik`).
- **Görselleştirme (Şekil 7.5):** Birim maliyet karşılaştırması için dikey sütun grafiği, araç bazlı km karşılaştırması için yatay çubuk grafiği.
- **İstisnalarla Yönetim Raporu (Çizelge 7.12c):** Planlanan bitiş tarihini geçtiği halde `Acik` kalan tahsislerin ayrı kırmızı vurgu tablosu olarak gösterilmesi (gerçek SQL çıktısı Bölüm 7.3'tedir).

### 6.4. Ekran–Veri Çapraz Listesi – CRUD (Kitap Çizelge 7.7)

*(**O**: Oku, **Y**: Yaz/Oluştur, **G**: Güncelle)*

| Ekran | `personel` | `arac` | `arac_talebi` | `gorev_tahsis` | `yakit_masraf` |
|---|---|---|---|---|---|
| **E-01 Sistem Girişi** | O | | | | |
| **E-02 Ana Panel** | O | O | O | O | |
| **E-03 Yeni Araç Talebi ve Taleplerim** | O | O | Y, O | O | |
| **E-04 Talep Onay Yönetimi** | O | | O, G | | |
| **E-05 Araç Tahsis, Teslim ve İade** | O | O, G | O, G | Y, O, G | |
| **E-06 Yakıt Masraf Girişi** | | O | | O | Y, O |
| **E-07 Filo Kullanım ve Maliyet Raporu** | O | O | O | O | O |
| **E-08 Araç Envanter ve Durum Listesi** | | Y, O, G | | | |

*Kontrol:* Tabloda boş satır (hiçbir tabloya bağlanmayan ekran) ve boş sütun (hiçbir ekranda kullanılmayan tablo) yoktur.

### 6.5. Karar Ağacı ve Sistem Konfigürasyonu (Seçmeli – Kitap 7.4.2 & Çizelge 7.9)

Dosya: [08-karar-agaci.mmd](../diyagramlar/08-karar-agaci.mmd)

```mermaid
flowchart LR
    D0{Sistem Geliştirme<br/>Kararı}
    D0 -- "Özel Geliştirme (-120.000 TL)" --> E1([Olay 1 - Beklenen NŞD: +142.500 TL])
    D0 -- "Hazır Paket (-180.000 TL)" --> E2([Olay 2 - Beklenen NŞD: +76.400 TL])
    D0 -- "Excel İyileştirme (-25.000 TL)" --> E3([Olay 3 - Beklenen NŞD: +18.200 TL])

    E1 -- "0.60 Yüksek Uyum" --> O11[1. Yıl +150k / 2. Yıl +200k]
    E1 -- "0.40 Orta Uyum" --> O12[1. Yıl +100k / 2. Yıl +140k]

    E2 -- "0.50 Standart Kullanım" --> O21[1. Yıl +140k / 2. Yıl +180k]
    E2 -- "0.50 Ek Uyarlama Gerekli" --> O22[1. Yıl +90k / 2. Yıl +130k]

    E3 -- "0.30 Kısmi Verim" --> O31[1. Yıl +35k / 2. Yıl +35k]
    E3 -- "0.70 Hata Devamı" --> O32[1. Yıl +15k / 2. Yıl +15k]
```

*Açıklama:* Karar ağacı, belirsizlik altında sistem seçimi alternatiflerinin beklenen NŞD sonuçlarını kıyaslamaktadır; en yüksek beklenen değer (`+142.500 TL`) Özel Geliştirme dalındadır. **Sistem Konfigürasyonu (Çizelge 7.9):** İstemci-Sunucu (Web) mimari; sunucu tarafında kurumsal web uygulama sunucusu ve ilişkisel SQL VTYS (SQLite / PostgreSQL), istemci tarafında standart web tarayıcısı (masaüstü/mobil uyumlu), günlük otomatik yedekleme ve rol bazlı parola güvenliği önerilmektedir.

### 6.6. Program Spesifikasyonları – Yapısal İngilizce (Kitap 6.4.14 & Çizelge 7.1)

Aşama 4'te programcılara rehberlik etmesi için iki kritik modülün iş mantığı **Yapısal İngilizce** (sahte kod) ile tanımlanmıştır:

**Modül `PRG-01`: Araç Tahsis ve Teslim (`E-05`)**
> `START` → `READ arac_talebi WHERE talep_id = input_talep_id` → `IF durum != 'Onaylandi' THEN WRITE 'Hata: Talep onaylı değil'; STOP` → `READ gorev_tahsis WHERE personel_id AND tahsis_durumu = 'Acik'` → `IF kayıt sayısı > 0 THEN WRITE 'Uyarı: Açık tahsis mevcut'; STOP` → `READ arac WHERE arac_id = input_arac_id` → `IF arac.durum != 'Musait' THEN WRITE 'Uyarı: Araç müsait değil'; STOP` → `COMPUTE teslim_km = arac.guncel_km` → `WRITE gorev_tahsis; UPDATE arac.durum = 'Gorevde'; UPDATE arac_talebi.durum = 'Tahsis Edildi'` → `STOP`

**Modül `PRG-02`: Araç İade ve Kilometre Güncelleme (`E-05`)**
> `START` → `READ gorev_tahsis WHERE tahsis_id = input_tahsis_id` → `IF input_iade_km < gorev_tahsis.teslim_km THEN WRITE 'Hata: İade km teslim km den küçük olamaz'; STOP` → `UPDATE gorev_tahsis SET iade_km, iade_tarihi, tahsis_durumu = 'Iade Edildi'` → `UPDATE arac SET guncel_km = input_iade_km, durum = 'Musait'` → `UPDATE arac_talebi SET durum = 'Tamamlandi'` → `STOP`

---

## 7. Aşama 4 – Veritabanı, Test ve Uygulamaya Geçiş (Kitap Bölüm 8)

### 7.1. Normalizasyon: 1NF → 2NF → 3NF Dönüşümü

Mevcut kâğıt "Araç Çıkış ve Masraf Takip Formu" tek bir düz tablo gibi düşünüldüğünde aşağıdaki normalizasyon adımlarından geçirilmiştir:
- **0NF (Ham Form):** `(talep_id, personel_id, ad_soyad, birim, arac_id, plaka, marka_model, teslim_km, iade_km, {fis_no, fis_tarihi, yakit_litre, tutar_tl})` — Yakıt fişleri tekrarlayan grup oluşturmaktadır.
- **1NF (Atomik Değerler):** Tekrarlayan `{fis_no, ...}` grubu ayrılarak bileşik anahtarlı `(talep_id, fis_no)` biçiminde atomik satırlara ayrılır; ancak `ad_soyad`, `plaka` gibi alanlar anahtarın sadece bir kısmına bağımlıdır (kısmi bağımlılık).
- **2NF (Kısmi Bağımlılıkların Giderilmesi):** Yakıt fişleri `yakit_masraf(masraf_id PK, tahsis_id FK, ...)` tablosuna; tahsis verileri `gorev_tahsis(tahsis_id PK, talep_id FK, arac_id FK, ...)` tablosuna ve talep verileri `arac_talebi(talep_id PK, personel_id FK, ...)` tablosuna ayrılır.
- **3NF (Geçişli Bağımlılıkların Giderilmesi):** `arac_talebi` veya `gorev_tahsis` içinde `personel_id` üzerinden gelen `ad_soyad`, `birim`, `ehliyet_sinifi` alanları `personel` tablosuna; `arac_id` üzerinden gelen `plaka`, `marka_model`, `yakit_turu` alanları `arac` tablosuna taşınır. Böylece tüm anahtar dışı alanlar yalnızca kendi birincil anahtarına tam ve doğrudan bağımlı hale gelir (5 tablo, 3NF).

### 7.2. Fiziksel Veritabanı Betikleri (`veritabani/`)

- [01-tablolar.sql](../veritabani/01-tablolar.sql): 5 tablo, `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL` ve `CHECK` kısıtları (`bitis_tarihi >= baslangic_tarihi`, `iade_km >= teslim_km`, `yakit_litre > 0`, `tutar_tl > 0`).
- [02-ornek-veri.sql](../veritabani/02-ornek-veri.sql): `personel` (6 kayıt), `arac` (6 kayıt), `arac_talebi` (9 kayıt), `gorev_tahsis` (5 kayıt), `yakit_masraf` (6 kayıt) olmak üzere her tabloda en az 5 kayıt yüklenmiştir.
- [03-sorgular.sql](../veritabani/03-sorgular.sql): 4 adet sorgu (`JOIN`, `GROUP BY`, `CTE` ön toplama ve İstisna Raporu dahil).

### 7.3. Rapor Sorgularının Çalıştırılmış Çıktıları (SQLite Doğrulaması)

Boş bir SQLite veritabanında `PRAGMA foreign_keys = ON` ile `01-tablolar.sql`, `02-ornek-veri.sql` ve `03-sorgular.sql` betikleri hatasız çalıştırılmıştır.

**Sorgu 1 Çıktısı – Aylık Birim Bazlı Filo Kullanım ve Yakıt Maliyeti Raporu (`JOIN` + `GROUP BY`):**

| `birim` | `toplam_gorev_sayisi` | `toplam_kat_edilen_km` | `toplam_yakit_litre` | `toplam_maliyet_tl` |
|---|---|---|---|---|
| `Saha Operasyon` | 3 | 470 | 67.1 | 3019.5 |
| `Satis` | 1 | 450 | 36.5 | 1606.0 |
| `Bakim` | 1 | 0 | 35.0 | 1575.0 |

**Sorgu 2 Çıktısı – Araç Bazlı Kullanım ve Maliyet Analizi:**

| `plaka` | `marka_model` | `yakit_turu` | `guncel_durum` | `gorev_sayisi` | `yapilan_km` | `toplam_yakit_tl` |
|---|---|---|---|---|---|---|
| `34MTH104` | Toyota Corolla Hibrit | Hibrit | `Musait` | 1 | 450 | 1606.0 |
| `34MTH102` | Ford Focus | Dizel | `Gorevde` | 1 | 0 | 1575.0 |
| `34MTH106` | Dacia Duster | Benzin | `Gorevde` | 1 | 0 | 1278.0 |
| `34MTH101` | Renault Megane | Dizel | `Musait` | 1 | 250 | 922.5 |
| `34MTH103` | Fiat Doblo Cargo | Dizel | `Musait` | 1 | 220 | 819.0 |
| `34MTH105` | Volkswagen Caddy | Dizel | `Bakimda` | 0 | 0 | 0.0 |

**Sorgu 3 Çıktısı – İstisnalarla Yönetim Raporu (Geciken Araç İadeleri, tarih < `2026-12-18`):**

| `tahsis_id` | `plaka` | `kullanan_personel` | `birim` | `gidilecek_yer` | `planlanan_iade_tarihi` | `teslim_km` | `tahsis_durumu` |
|---|---|---|---|---|---|---|---|
| 4 | `34MTH106` | Ahmet Kaya | Saha Operasyon | Tekirdag Corlu | `2026-12-16` | 53800 | `Acik` |

### 7.4. Test Spesifikasyonu (Kitap Çizelge 8.3)

Tüm testler SQLite veritabanı üzerinde çalıştırılarak `06-akis-cizelgesi.mmd` diyagramındaki her karar dalı ve veri kısıtı doğrulanmıştır:

| Test No | İhtiyaç | Senaryo (Karar Dalı) | Girdi | Beklenen Sonuç | Gerçekleşen Sonuç |
|---|---|---|---|---|---|
| **T-01** | `İ-03`, `İ-05`, `İ-06` | Geçerli araç tahsisi (`C1=E, C2=H, C3=E`) | `talep_id=5` (`Onaylandi`), `personel_id=2` (açık yok), `arac_id=1` (`Musait`) | Tahsis kaydı oluşur; araç `Gorevde`, talep `Tahsis Edildi` olur | **Başarılı:** `gorev_tahsis` kaydı oluştu; araç `Gorevde`, talep `Tahsis Edildi` olarak güncellendi |
| **T-02** | `İ-03` | Onaysız talebe tahsis denemesi (`C1=Hayır`) | `talep_id=6` (`Beklemede`), `arac_id=3` | Kayıt oluşmaz, hata mesajı verilir | **Başarılı:** `HATA: Talep henuz onaylanmamis` döndü, kayıt eklenmedi |
| **T-03** | `İ-04` | Açık tahsisi olan personele ikinci tahsis (`C2=Evet`) | `talep_id=8` (`Onaylandi`, `personel_id=3`'ün `tahsis_id=3` açık) | Kayıt oluşmaz, açık araç uyarısı verilir | **Başarılı:** `UYARI: Acik arac iade edilmeden yeni tahsis yapilamaz` döndü |
| **T-04** | `İ-05` | Bakımdaki araca tahsis denemesi (`C3=Hayır`) | `talep_id=10` (`Onaylandi`), `arac_id=5` (`Bakimda`) | Kayıt oluşmaz, araç müsait değil uyarısı verilir | **Başarılı:** `UYARI: Secilen arac musait degil (durum=Bakimda)` döndü |
| **T-05** | `İ-10` | Bitiş tarihinin başlangıçtan önce girilmesi | `baslangic_tarihi='2026-12-20'`, `bitis_tarihi='2026-12-18'` | Veritabanı `CHECK` kısıtı reddeder | **Başarılı:** `IntegrityError: CHECK constraint failed: bitis_tarihi >= baslangic_tarihi` |
| **T-06** | `İ-07`, `İ-10` | Negatif yakıt litresi girişi | `yakit_litre = -5` | Veritabanı `CHECK` kısıtı reddeder | **Başarılı:** `IntegrityError: CHECK constraint failed: yakit_litre > 0` |

### 7.5. Uygulamaya Geçiş ve Kullanım (Kitap 8.6–8.10, Şekil 8.2)

- **Geçiş Stratejisi – Aşamalı ve Kısa Paralel Pilot Geçiş:** Kâğıt "Araç Çıkış Defteri" ile ani geçiş yapılması veri kaybı ve saha operasyonunda aksama riski doğuracağından, kurum için **15 günlük Paralel Destekli Pilot (Aşamalı) Geçiş** seçilmiştir (Şekil 8.2). İlk 2 haftada **Saha Operasyon** birimi hem FİLOTA'ya hem deftere kayıt girecek; veri tutarlılığı doğrulandıktan sonra diğer birimler de sisteme alınarak kâğıt defter tamamen kaldırılacaktır.
- **Kullanıcı Direnciyle Baş Etme (Kitap 8.9–8.10, Çizelge 8.5):**
  1. *Eğitim ve İletişim:* Her rol için 30 dakikalık uygulamalı eğitim ve kısa **Kullanıcı Kılavuzu** (Çizelge 7.4: sık yapılan işlemler ve hata mesajları) sunulacaktır.
  2. *Katılım:* Pilot süreçte Filo Sorumlusu ve saha teknisyenlerinden alınan geri bildirimler doğrudan ekran iyileştirmelerine yansıtılacaktır.
- **Kısa Kullanıcı Kılavuzu ve Hata Mesajları Özeti (Kitap Çizelge 7.4):**
  - *Araç Talebi Oluşturma (`E-03`):* Gidilecek yer, görev amacı ve tarih aralığı girilip `Talebi Gönder` tıklanır; onay beklenir.
  - *Sık Karşılaşılan Uyarılar:* `"Açık araç iade edilmeden yeni tahsis yapılamaz"` uyarısı alındığında, önce `E-05` ekranından önceki görevin `iade_km` girişiyle kapatılması gerekir. Yardım Masası: `filo-destek@marmarateknik.com`.

---

## 8. Değerlendirme

- **Sistemin Güçlü Yönleri:** Talep–onay–tahsis–iade–masraf zinciri 3NF veritabanında uçtan uca bağlanmış, çakışan araç atamaları ve onaysız çıkışlar iş kurallarıyla engellenmiştir. Aylık raporlama süresi günlerden saniyelere indirilmiştir.
- **Sınırlılıklar:** Sistem şu aşamada yakıt fişi girişini manuel doğrulamaya bırakmakta, araç bakım tarihçesini ve GPS konum verisini takip etmemektedir. Ayrıca mevcut prototip veritabanı katmanı ve Google Stitch arayüz tasarımları düzeyindedir.
- **Gelecekte Eklenebilecekler:** Taşıt tanıma sistemi (TTS) API entegrasyonu ile yakıt fişlerinin otomatik aktarımı, trafik sigortası/muayene yaklaşan araçlar için otomatik e-posta bildirimi ve mobil saha uygulaması.

---

## 9. Kaynakça

1. Yüregir, O. H. (2001). *Bilişimde Sistem Analizi ve Tasarımı*. Nobel Kitabevi, Adana. (Bölüm 4, 5, 6, 7, 8 ve 10).
2. Sevindik, T. (2026). *Bilişim Sistemleri ve Teknolojileri Bölümü – Sistem Analizi ve Tasarımı Dersi Dönem Sonu Ödevi Hazırlık Rehberi*.
3. Mermaid.js Dokümantasyonu – `mermaid.live`
4. Google Stitch Arayüz Tasarım Platformu – `https://stitch.google.com/z`

---

## 10. Ekler

### Ek 1: Simüle Görüşme Notu (**Simülasyon**)

- **Simülasyon Etiketi:** Simülasyon – Kurum Tanımıyla Tutarlı Birebir Görüşme Dökümü (Kitap Çizelge 6.3 Kurallarına Uygun)
- **Görüşülen Kişi:** Canan Çelik – Filo Sorumlusu (Kıdem: 6 yıl)
- **Görüşmeyi Yapan:** Yusuf Görkem Şen | **Tarih:** 21.12.2026 | **Süre:** 25 dk

**S1 – Görev ve Amaç:** Günlük iş akışınızda araç yönetimini nasıl yürütüyorsunuz?
> **C. Çelik:** 16 aracımız var, 145 kişilik firmada özellikle 42 saha teknisyeni ve 18 satış temsilcisi gün içinde sürekli araç istiyor. Günde 25 civarı çıkış-dönüş oluyor. Talepler genelde WhatsApp grubundan ya da telefonla geliyor.

**S2 – Mevcut Araçlar ve Kayıt:** Talepleri ve araçların durumunu nasıl takip ediyorsunuz?
> **C. Çelik:** Masamda kâğıt "Araç Çıkış Defteri" var. Plakayı, giden personeli ve çıkış kilometresi okuyabildiğim kadarıyla yazıyorum. Ama bazen aynı gün iki farklı ekip için aynı araca söz vermiş olabiliyorum çünkü hangi aracın bakımda ya da dışarıda olduğunu kâğıttan hızlı görmek zor.

**S3 – Onay Süreci:** Yöneticilerin onayı nasıl alınıyor?
> **C. Çelik:** Çoğunlukla sözlü "müdürümün haberi var" deniyor. Sonradan birim yöneticisi "ben bu göreve onay vermemiştim" diyebiliyor. Ret verdiğimiz taleplerin de bir kaydı yok, neden reddedildiği unutuluyor.

**S4 – İade ve Kilometre Sorunları:** Araç iadesinde yaşadığınız en sık sorun nedir?
> **C. Çelik:** Personel aracı bazen geç getiriyor ya da önceki görevden kalan aracı teslim etmeden yeni görev için anahtar istiyor. Dönüş kilometresini yazmayı unutanlar oluyor; bu da aylık km hesabını bozuyor.

**S5 – Yakıt ve Raporlama:** Aylık yakıt raporunu nasıl çıkarıyorsunuz?
> **C. Çelik:** Ay boyunca fişler poşette birikiyor, ay sonunda Excel'e tek tek giriyorum. Yaklaşık 180 fiş oluyor. Hangi birimin ne kadar yakıt harcadığını çıkarmak ayın 10'unu buluyor.

**S6 – İyileştirme Beklentisi:** Yeni sistemde öncelikli olarak neleri görmek istersiniz?
> **C. Çelik:** Yönetici onaylamadan talep önüme düşmesin, açık aracı olan personele sistem yeni araç vermesin, araç durumları (müsait/görevde/bakımda) net görünsün ve ay sonunda tek tuşla birim bazlı rapor alabileyim.

---

### Ek 2: Simüle Anket Formu ve Sonuçları (**Simülasyon**)

- **Simülasyon Etiketi:** Simülasyon – 8 Soruluk Kapalı Uçlu Anket ve 10 Kurgusal Yanıt Özeti (Kitap Çizelge 6.5 Kurallarına Uygun)
- **Katılımcı Profili (10 Kişi):** 6 Talep Eden Personel (Saha Operasyon, Satış, Bakım), 3 Birim Yöneticisi, 1 Filo Sorumlusu.

| Soru No | Anket Sorusu (Kapalı Uçlu) | Sık / Katılıyorum (%) | Kısmen / Bazen (%) | Hiç / Katılmıyorum (%) |
|---|---|---|---|---|
| **S1** | Araç taleplerinin WhatsApp/sözlü yerine tek bir web formundan alınması işinizi kolaylaştırır mı? | %90 (9/10) | %10 (1/10) | %0 (0/10) |
| **S2** | Mevcut durumda hangi aracın müsait olduğunu göremediğiniz için gecikme yaşıyor musunuz? | %90 (9/10) | %10 (1/10) | %0 (0/10) |
| **S3** | Birim yöneticisi onay/ret sürecinin ve ret gerekçesinin sistemde görünmesi gerekir mi? | %80 (8/10) | %20 (2/10) | %0 (0/10) |
| **S4** | Planlanan iade tarihini geçen araçlar için sistemin uyarı üretmesi faydalı olur mu? | %70 (7/10) | %20 (2/10) | %10 (1/10) |
| **S5** | Açık görevi olan personele yeni araç tahsis edilmemesi kuralını destekliyor musunuz? | %70 (7/10) | %20 (2/10) | %10 (1/10) |
| **S6** | Yakıt fişlerinin ay sonunu beklemeden görev bazlı sisteme girilmesi uygun mudur? | %80 (8/10) | %10 (1/10) | %10 (1/10) |
| **S7** | Birim ve araç bazlı aylık maliyet raporlarına anlık erişim karar vermeyi hızlandırır mı? | %90 (9/10) | %10 (1/10) | %0 (0/10) |
| **S8** | Tarih ve km doğrulamalarının sistem tarafından otomatik kontrol edilmesini ister misiniz? | %100 (10/10) | %0 (0/10) | %0 (0/10) |

---

### Ek 3: Google Stitch Ekran İstemleri Özeti

Tüm ekran kartları ve kopyala-yapıştır hazır Google Stitch (`https://stitch.google.com/z`) istemleri [ekranlar/stitch-istemleri.md](../ekranlar/stitch-istemleri.md) dosyasında yer almaktadır. Kullanılan ekran kodları: `E-01` Sistem Girişi, `E-02` Ana Panel, `E-03` Yeni Araç Talebi ve Taleplerim, `E-04` Talep Onay Yönetimi, `E-05` Araç Tahsis, Teslim ve İade, `E-06` Yakıt Masraf Girişi, `E-07` Filo Kullanım ve Maliyet Raporu, `E-08` Araç Envanter ve Durum Listesi.

---

### Ek 4: Yapay Zekâ Kullanım Beyanı

| Kullanılan Araç | Kullanım Amacı | Verilen İstem / Yönlendirme Özeti | Çıktı Üzerinde Yapılan Kontrol ve Değişiklikler |
|---|---|---|---|
| **Gemini (Antigravity)** | Kurgusal kurum senaryosu, simüle görüşme/anket metinleri, Mermaid diyagramları, SQL betikleri ve Stitch istemlerinin yapılandırılması | Ders kitabı (Yüregir, 2001) ve ödev hazırlık rehberi kurallarına uyarak örnek konular dışından bir sistem seçilmesi; İFAD, VAD, VİD, Veri Sözlüğü, SQL ve Stitch istemlerinin birbirleriyle tutarlı üretilmesi | • İlk SQL rapor sorgusunda 1-to-N `yakit_masraf` birleşimi nedeniyle kat edilen km'nin çift sayıldığı SQLite testiyle tespit edilip `CTE` ön toplama eklenerek düzeltildi.<br>• `02-ornek-veri.sql` içinde reddedilen talebe bağlı tahsis kaydı tutarsızlığı giderildi.<br>• Tüm tablo ve sütun adlarının VİD, Veri Sözlüğü, CRUD matrisi ve Stitch istemleriyle birebir eşleşmesi doğrulandı. |
| **Google Stitch** (`stitch.google.com/z`) | `E-01`–`E-08` ekranlarının görsel arayüz prototipinin üretilmesi | Ekran Hiyerarşisi ve Veri Sözlüğü tamamlandıktan sonra `ekranlar/stitch-istemleri.md` içindeki istemlerin uygulanması | Üretilecek görsellerde Veri Sözlüğü dışı alanlar temizlenecek, eksik alanlar (`ehliyet_sinifi`, `teslim_km`, `red_nedeni`) korunacaktır. |
