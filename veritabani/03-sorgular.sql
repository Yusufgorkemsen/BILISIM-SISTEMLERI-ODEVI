-- FİLOTA: Raporlama ve İş Süreci Sorguları

-- SORGU 1 (Ana Rapor Tasarımı - JOIN + GROUP BY):
-- Aralık 2026 Birim Bazlı Filo Kullanım, Mesafe ve Yakıt Maliyeti Raporu
WITH masraf_ozet AS (
    SELECT
        tahsis_id,
        SUM(yakit_litre) AS tahsis_yakit_litre,
        SUM(tutar_tl)    AS tahsis_maliyet_tl
    FROM yakit_masraf
    GROUP BY tahsis_id
)
SELECT
    p.birim                                              AS birim,
    COUNT(gt.tahsis_id)                                  AS toplam_gorev_sayisi,
    COALESCE(SUM(CASE WHEN gt.iade_km IS NOT NULL
                      THEN gt.iade_km - gt.teslim_km
                      ELSE 0 END), 0)                    AS toplam_kat_edilen_km,
    ROUND(COALESCE(SUM(mo.tahsis_yakit_litre), 0), 2)    AS toplam_yakit_litre,
    ROUND(COALESCE(SUM(mo.tahsis_maliyet_tl), 0), 2)     AS toplam_maliyet_tl
FROM personel p
JOIN arac_talebi atal     ON atal.personel_id = p.personel_id
JOIN gorev_tahsis gt      ON gt.talep_id = atal.talep_id
LEFT JOIN masraf_ozet mo  ON mo.tahsis_id = gt.tahsis_id
GROUP BY p.birim
ORDER BY toplam_maliyet_tl DESC;

-- SORGU 2 (Araç Bazlı Maliyet ve Verimlilik Analizi - JOIN + GROUP BY):
WITH masraf_ozet AS (
    SELECT
        tahsis_id,
        SUM(tutar_tl) AS tahsis_maliyet_tl
    FROM yakit_masraf
    GROUP BY tahsis_id
)
SELECT
    a.plaka                                              AS plaka,
    a.marka_model                                        AS marka_model,
    a.yakit_turu                                         AS yakit_turu,
    a.durum                                              AS guncel_durum,
    COUNT(gt.tahsis_id)                                  AS gorev_sayisi,
    COALESCE(SUM(CASE WHEN gt.iade_km IS NOT NULL
                      THEN gt.iade_km - gt.teslim_km
                      ELSE 0 END), 0)                    AS yapilan_km,
    ROUND(COALESCE(SUM(mo.tahsis_maliyet_tl), 0), 2)     AS toplam_yakit_tl
FROM arac a
LEFT JOIN gorev_tahsis gt ON gt.arac_id = a.arac_id
LEFT JOIN masraf_ozet mo ON mo.tahsis_id = gt.tahsis_id
GROUP BY a.arac_id, a.plaka, a.marka_model, a.yakit_turu, a.durum
ORDER BY toplam_yakit_tl DESC, a.plaka ASC;

-- SORGU 3 (İstisnalarla Yönetim Raporu - Geciken Araç İadeleri):
-- Bitiş tarihi 2026-12-18'den önce olduğu halde hala 'Acik' durumda olan tahsisler
SELECT
    gt.tahsis_id,
    a.plaka,
    p.ad_soyad                                           AS kullanan_personel,
    p.birim,
    atal.gidilecek_yer,
    atal.bitis_tarihi                                    AS planlanan_iade_tarihi,
    gt.teslim_km,
    gt.tahsis_durumu
FROM gorev_tahsis gt
JOIN arac_talebi atal ON atal.talep_id = gt.talep_id
JOIN personel p       ON p.personel_id = atal.personel_id
JOIN arac a           ON a.arac_id = gt.arac_id
WHERE gt.tahsis_durumu = 'Acik'
  AND atal.bitis_tarihi < '2026-12-18'
ORDER BY atal.bitis_tarihi ASC;

-- SORGU 4 (Operasyonel Liste - Onay Bekleyen ve Tahsis Bekleyen Talepler):
SELECT
    atal.talep_id,
    p.ad_soyad                                           AS talep_eden,
    p.birim,
    atal.gidilecek_yer,
    atal.baslangic_tarihi,
    atal.bitis_tarihi,
    atal.durum
FROM arac_talebi atal
JOIN personel p ON p.personel_id = atal.personel_id
WHERE atal.durum IN ('Beklemede', 'Onaylandi')
ORDER BY atal.baslangic_tarihi ASC;
