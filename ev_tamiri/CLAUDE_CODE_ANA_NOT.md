# Onarıver — Claude Code ana notu
Uygulamanın adı **Onarıver** (kullanıcı onayladı). Uygulama görünen adı ve mağaza adı bu olacak; paket kimliğini yayından önce kullanıcıya sor.
Bu klasör uygulamanın tüm içeriğini taşır. Önce bu notu oku; diğer dosyaları yalnızca ilgili adımda aç. İçerik metinlerini yeniden yazma, olduğu gibi kullan.

## Dosyalar
| Dosya | Ne |
|---|---|
| `arizalar/<kategori>.json` (14 dosya) | 200 arıza rehberi. Şema: `arizalar/_SEMA.md` |
| `arizalar/_LISTE.csv`, `_INDEKS.csv` | id, kategori, ad (+ zorluk, süre, güvenlik özeti) |
| `riskli_isler.json` | 22 asla-kendin-yapma işi (RSK001-022) |
| `GUVENLIK_KURALLARI.md` | Zorunlu güvenlik akışları (kod buna uymalı) |
| `magazalar/magazalar.csv` | 114 Koçtaş (52 normal, 62 Fix) + 9 Bauhaus, resmî sitelerden, 2026-12-17. Koordinat YOK |
| `magazalar/il_ozeti.csv` | 81 il, il başına mağaza sayısı (37 ilde var, 44 ilde yok) |
| `magazalar/ARAMA_LINKLERI.md`, `KAYNAKLAR.md` | Ürün arama link kalıpları, kaynaklar ve eksikler |

## Ürün
Kullanıcı arızanın fotoğrafını/videosunu çeker → uygulama 200 arızadan birini tanır → malzeme listesi + ilkokul çocuğuna anlatır gibi adımlar → malzemeyi nereden alacağı (harita + mağaza arama linki). Riskli işler asla rehber açmaz, ustaya yönlendirir. Dil: Türkçe. Hedef: önce Android, kod iOS'a hazır.

## Teknik
- **Flutter (Dart)**, tek kod tabanı. Durum yönetimi: Riverpod. Yerel veri: JSON'lar `assets/` içinde, açılışta belleğe (200 kayıt ≈ 470 KB). Rehberler **çevrimdışı** çalışır.
- **Fotoğraf analizi (tek ücretli parça):** cihaz görüntüyü 768 px'e küçültür, videodan 3 kare alır → kendi küçük sunucu fonksiyonun (ör. Cloudflare Worker veya Firebase Function; API anahtarı uygulamada OLMAZ) → Claude API, görüntü destekli en küçük model (ör. `claude-haiku-5-5`).
  - Sistem istemi: 200 arızanın `id | ad | foto_ipuclari` satırları + 22 RSK satırı (sabit metin → prompt caching ile önbelleğe al).
  - Model yalnızca JSON döner: `{"id":"MSL001"|null,"rsk":"RSK005"|null,"guven":0-1,"alternatifler":["…","…"]}`. Rehber metni üretmez.
  - Karar: `rsk` doluysa → Ustaya yönlendir ekranı. `guven ≥ 0.7` → rehber. `0.4–0.7` → "Bunlardan hangisi?" (3 aday, fotoğraflı kart). `< 0.4` veya `id` null → kategoriden seç / ustaya git.
  - Kayıtta `riskli_yonlendirme` doluysa rehberin başında sarı "Eğer şuna benziyorsa DUR" kutusu gösterilir (o RSK'nin adıyla). Bu alan rehberi ENGELLEMEZ.
  - Fotoğraf sunucuda saklanmaz; ilk kullanımda açık rıza (KVKK) ekranı.
- Fotoğrafsız yollar da olmalı: kategori ızgarası ve metin arama (ad + foto_ipuclari üzerinde yerel arama).

## Ekranlar
1. Ana: "Fotoğraf çek", "Video çek", kategori ızgarası, arama.
2. Analiz sonucu / aday seçimi.
3. Güvenlik kapısı (`guvenlik` alanına göre): `su_kapat` → vana kapatma kartı + TSS004 linki; `elektrik_kapat` → "Sigortayı kapattım" kutusunu KULLANICI işaretler + kontrol kalemi testi; `cihaz_fisten_cek` → fişi çek kartı.
4. Rehber: üstte zorluk, süre, kırmızı `uyarilar` kutusu; sekmeler "Malzemeler" / "Adımlar"; adımlar tek tek tam ekran, büyük yazı, "Sökmeden önce fotoğraf çek" düğmesi, isteğe bağlı sesli okuma (TTS). Sonda `ustaya_git` maddeleri + "Yapamadım, usta bul" düğmesi + `kontrol` metni.
5. Malzeme listesi: işaretlenebilir liste, paylaş (WhatsApp), her satırda "Koçtaş'ta ara" / "Hepsiburada'da ara" (aşağıdaki kalıplar, `arama` alanından).
6. Harita / mağazalar: il seçimi veya konum izni → o ildeki Koçtaş/Bauhaus listesi ve haritada iğneler; "Yakındaki nalburlar" düğmesi. İlde mağaza yoksa "Bu ilde zincir mağaza yok" + nalbur düğmesi + online arama.
7. Ustaya yönlendir: RSK mesajı (acil olanlarda 112 / 187 düğmesi önce), usta bulma bağlantısı.
8. Profil: yaptığım işler, rozetler, önce/sonra fotoğrafı paylaşma. Fiyat veritabanı YOK; "tasarruf" sayacı kullanıcının kendi girdiği tutarla çalışır.

## Mağaza ve harita
- `magazalar.csv` koordinatsız. Derleme betiği adresleri bir kez Nominatim (OpenStreetMap) ile koordinata çevirsin (saniyede 1 istek, kendi User-Agent'ı, sonuç `assets/magazalar_geo.json`'a yazılır, bulunamayanlar listelenir, insan kontrolü). İki Koçtaş satırında (Kartal, Ümraniye Akyaka Park) adres boş: resmî sayfadan elle tamamla.
- Harita: `flutter_map`. OSM'nin kendi kutucuk sunucusu yoğun ticari kullanım için uygun değil; yayın öncesi bir kutucuk sağlayıcısı seçilmeli (kullanıcı kararı).
- **Yakındaki nalburlar (önerilen, ücretsiz):** Google'ın anahtarsız Maps URL'si: `https://www.google.com/maps/search/?api=1&query=nalbur` (Android'de Google Haritalar uygulamasını kullanıcının konumunda açar). Ek olarak isteğe bağlı OSM Overpass (`shop=hardware|doityourself`) iğneleri; eksik olabilir. Ücretli Google Places API yalnızca kullanıcı karar verirse.
- Tek mağaza için yol tarifi: `https://www.google.com/maps/search/?api=1&query=<mağaza adı + adres>`.

## Satıcıya yönlendirme linkleri (`{q}` = UTF-8 yüzde kodlu, boşluk `+`)
- Koçtaş: `https://www.koctas.com.tr/search?text={q}` (sayfa açılıyor, başlık sorguyu doğru gösteriyor; ürün listesi JS ile geliyor) ✔
- Hepsiburada: `https://www.hepsiburada.com/ara?q={q}` (ürünler doğrulandı) ✔
- Bauhaus: `https://www.bauhaus.com.tr/search?q={q}` ve Trendyol: `https://www.trendyol.com/sr?q={q}` → doğrulanmadı; ilk Android derlemesinde tarayıcıda test et, çalışmazsa düğmeyi gizle.
- Linkler `url_launcher` ile harici tarayıcıda açılır. Ortaklık (affiliate) kodu eklenecek yer bir yapılandırma dosyasında dursun; şu an kod yok.

## Gelir (kararlar kullanıcıda)
- Koçtaş ve Bauhaus'un kamuya açık bir ortaklık programı bulunamadı. Trendyol'un influencer programı (10 bin+ takipçi şartı) ve Hepsiburada "Link Gelir" (resmî sayfası bulunamadı) araştırılabilir.
- Premium: sınırsız fotoğraf analizi + reklamsız (ücretsiz katmanda aylık sınırlı analiz). Rehberler her zaman ücretsiz.
- "Usta bul" yönlendirmesi (ör. Armut gibi bir platformla anlaşma) → anlaşma yapılana kadar düz bağlantı veya Google Haritalar'da "<meslek>" araması.

## Kabul testleri
1. 200 kayıt ve 22 RSK yükleniyor; şema doğrulama testi (`_SEMA.md` alanları, 5–12 adım, geçerli `guvenlik` değerleri, `benzer_arizalar` id'leri mevcut).
2. Uçak modunda: kategori → rehber → adımlar sorunsuz açılıyor.
3. `elektrik_kapat` rehberinde kutu işaretlenmeden 1. adım görünmüyor.
4. Analiz `rsk` dolu dönerse rehber hiç açılmıyor; RSK001/019/020'de acil arama düğmesi ilk sırada.
5. Düşük güvende aday seçimi ekranı çıkıyor; sahte (rastgele) bir fotoğraf rehber açmıyor.
6. Balıkesir seçilince 5 Koçtaş (Karesi, Edremit, 3 Ayvalık Fix) listeleniyor; mağazası olmayan bir ilde (ör. Bitlis) boş durum + nalbur düğmesi çıkıyor.
7. Malzeme satırındaki Koçtaş/Hepsiburada linkleri Türkçe karakterli terimde (ör. "sifon contası") doğru sonuç sayfasını açıyor.
8. API anahtarı APK içinde yok (derlenmiş paketi tara).
9. Tüm metinler Türkçe; hiçbir ekranda fiyat yok.

## Sıra
A1 iskelet + veri yükleme + kategori/rehber (çevrimdışı) → A2 güvenlik kapıları → A3 malzeme listesi + linkler → A4 mağaza listesi + harita → A5 fotoğraf analizi (sunucu fonksiyonu) → A6 profil/rozetler → A7 premium. Her aşamadan sonra kabul testlerini çalıştır.
