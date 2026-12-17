# Onarıver — ilerleme notları
Uygulama: `../onariver/` (Flutter 3.50.3, Riverpod). SDK oturumda /opt/flutter'a kuruldu (kalıcı değil).
Veri: `ev_tamiri/arizalar/*.json` + `riskli_isler.json` → `onariver/assets/` kopyası (içerik değişirse yeniden kopyala).

## Kararlar
- Paket kimliği GEÇİCİ: `com.example.onariver` — yayından önce kullanıcıya sorulacak.
- Kategori görünen adları `lib/data/models.dart` `kategoriler` haritasında.
- Arama: Türkçe sadeleştirme (`normalize`), ön ek eşleşmesi, ad=3 / foto_ipuclari=1 puan.
- Fotoğraf/video düğmeleri A5'e kadar ana ekranda YOK (göstermelik düğme yok).
- Android SDK yok → APK derlenmedi; testler `flutter test` ile.
- Commit/push henüz yapılmadı (repo gizlilik sayfaları reposu; kullanıcı onayı bekleniyor).

## Aşamalar
- [x] A1 iskelet, veri yükleme, kategori/arama/rehber/adım ekranı. Kabul 1, 2 geçti (`test/veri_test.dart`, `test/akis_test.dart`).
- [ ] A2 güvenlik kapıları (+ sökmeden önce fotoğraf, TTS, usta bul, yasal metin)
- [ ] A3 malzeme listesi + linkler
- [ ] A4 mağaza + harita
- [ ] A5 foto analizi (ücretli — kullanıcıya sor)
- [ ] A6 profil/rozet
- [ ] A7 premium (kullanıcıya sor)
