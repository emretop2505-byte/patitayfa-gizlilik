# Mağaza listesi — kaynaklar ve yöntem

Toplama tarihi: 2026-12-17. Yalnızca zincirlerin kendi resmi sayfaları kullanıldı. Hiçbir mağaza tahminle eklenmedi.

## Toplamlar
- **Koçtaş: 114 mağaza** (52 Koçtaş + 62 Koçtaş Fix). 37 ilde.
- **Bauhaus: 9 mağaza.** 4 ilde: Ankara, Antalya, Bursa, İstanbul.
- **En az bir mağazası olan il: 37.** Mağazası olmayan il: 44. (Bauhaus'un olduğu 4 ilin hepsinde Koçtaş da var.)
- Enlem/boylam: iki resmi kaynakta da okunabilir koordinat yok. Bu sütunlar boş.

## Koçtaş
| Kaynak | Yöntem | Sonuç |
|---|---|---|
| https://www.koctas.com.tr/sitemap.xml | WebFetch | Sitemap index. İçinde `storedetail-tr-try.xml` var. |
| https://www.koctas.com.tr/koctasSitemaps/storedetail-tr-try.xml | WebFetch | 120 mağaza detay URL'si (`/store-finder/{slug}/{id}`). |
| https://www.koctas.com.tr/store-finder/{slug}/{id} (her satırın `kaynak_url` sütununda) | Her sayfa tek tek WebFetch ile okundu | Mağaza adı, adres, telefon. |
| https://www.koctas.com.tr/store-finder | WebFetch | Liste JS ile yükleniyor. Sunucudan gelen HTML'de mağaza yok. JSON uç noktası görünmedi. |

- koctas.com.tr bu ortamın proxy'sinde doğrudan erişime kapalı (curl → 403, "host not allowed"). Tüm okumalar WebFetch ile yapıldı. WebFetch bazı sayfalar için önbellekteki kopyayı verdi (retrieved_at 2026-09-18 ile 2026-10-27 arası). Yani bazı adresler 2026 Eylül–Ekim durumunu yansıtıyor olabilir.
- **Listeden çıkarılan 6 sitemap girdisi:** `5001/5001` (boş sayfa), `koctas-3011-tek-depo/3011` ve `koctas-3013-tek-depo/3013` (depo; sayfada mağaza bilgisi yok), `mod-depo-eryaman/3012`, `mod-depo-kartal/3002`, `mod-depo-bursa-anatolium/3015`. Mod Depo Eryaman sayfası Koçtaş Eryaman ile aynı adresi ve telefonu veriyor. Bunlar ayrı perakende mağaza değil, mağaza içi depo birimleri olarak değerlendirildi (3013, 3002 ve 3015 açılmadı).
- **Adresi okunamayan 2 mağaza:** WebFetch defalarca sunucu hatası verdi. Resmi sitemap'te yer aldıkları için listede ve sayılarda tutuldu. Adres ve telefonları boş; adları URL slug'ından türetildi:
  - Koçtaş İstanbul Kartal (id 1001)
  - Koçtaş İstanbul Ümraniye Akyaka Park AVM (id 2063)
- **Telefonu olmayan mağazalar:** Mardin (2075), Taşdelen (2074) ve Silivri (2070) sayfalarında telefon alanı "null". Bu yüzden boş bırakıldı.
- **Format:** Mağaza adında "Fix" geçenler `Koçtaş Fix`, diğerleri `Koçtaş` olarak işaretlendi. "Koçtaş Yalova Merkez" (id 6290) Fix serisinden bir ID taşıyor ama adında Fix yok. Bu yüzden `Koçtaş` olarak bırakıldı (belirsiz).
- **İl / ilçe:** Resmi adres metninden alındı. Adres ilçeyi açıkça yazmıyorsa (yalnızca semt adı varsa: Dokuma, Ümitköy, Bahçeşehir, Emek, Görükle, Mimaroba, Halkalı, Kariaport/Meşelik, Afyon, Çanakkale, Söğütözü) ilçe boş bırakıldı. "Merkez" yazan yerler kaynakta yazdığı gibi korundu. Denizli ve Trabzon büyükşehir; ilçe kaynakta "Merkez" yazıyor. Üç istisnada ilçe mağaza adından alındı: Maltepe Mesa Cadde Fix ve adresi okunamayan Kartal ile Ümraniye Akyaka. Göktürk Fix'in kaynakta "Eyüp" yazan ilçesi güncel adıyla Eyüpsultan olarak girildi.
- Sitemap'in güncelliği doğrulanamadı. Yeni açılan ve sitemap'te olmayan mağazalar eksik kalmış olabilir. Kapanmış bir mağaza da sayfası hâlâ yayında olduğu için listede kalmış olabilir. Hiçbir okunan sayfada "kapandı" ibaresi görülmedi.
- Kurumsal sayfadaki eski "45 mağaza, 20 il" ifadesi (https://koctas.com.tr/en/corporate/koctas-from-past-to-present) tarihsiz ve güncel değil. Kullanılmadı.
- Telefon biçimleri kaynakta yazıldığı gibi bırakıldı. Didim Fix için kaynakta "0(2569 221 3300" yazıyor; muhtemelen 0(256) 221 3300.

## Bauhaus Türkiye
| Kaynak | Yöntem | Sonuç |
|---|---|---|
| https://www.bauhaus.com.tr/bauhaus-magazalari | WebFetch (önbellek kopyası, retrieved_at 2026-10-24) | 9 mağaza: ad, adres, telefon. Koordinat yok. Mağaza detay sayfası yok ("Çalışma Saatleri" linkleri `#`). |

- bauhaus.com.tr de proxy'de doğrudan erişime kapalı (curl → 403). Okuma WebFetch ile yapıldı.
- "Bauhaus İstanbul Beylikdüzü" mağazasının resmi adresinde ilçe Esenyurt yazıyor. İlçe Esenyurt olarak girildi.
- Sayfada "yakında" ibaresi ya da başka bir mağaza yok. Basında 2026'da yeni Bauhaus açılışlarından söz eden haberler var (ör. emlakkulisi.com). Resmi listede görünmedikleri için eklenmedi. Önbellek kopyası Ekim 2026 tarihli olduğundan sonradan açılmış bir mağaza eksik olabilir.

## Dosyalar
- `magazalar.csv`: 123 satır (114 Koçtaş + 9 Bauhaus). UTF-8 (BOM'lu, Excel uyumlu).
- `il_ozeti.csv`: 81 il, plaka sırasıyla.
