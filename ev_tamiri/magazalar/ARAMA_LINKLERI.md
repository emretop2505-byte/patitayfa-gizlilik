# Ürün arama linki kalıpları (2026-12-17)

`{q}` = URL-encode edilmiş arama metni: UTF-8, yüzde kodlaması, boşluk `+` (ya da `%20`).
Örnekler: `teflon bant` → `teflon+bant`; `sifon contası` → `sifon+contas%C4%B1` (ı = `%C4%B1`, ş = `%C5%9F`, ç = `%C3%A7`, ğ = `%C4%9F`, ü = `%C3%BC`, ö = `%C3%B6`, İ = `%C4%B0`).

Not: Bu ortamda koctas.com.tr, bauhaus.com.tr ve trendyol.com proxy'de doğrudan (curl) erişime kapalı. Testler WebFetch ile yapıldı. WebFetch HTTP durum kodunu göstermiyor. "Sayfa döndü" ifadesi, hata olmadan içerik geldiği anlamına geliyor (muhtemelen 200). WebFetch robots.txt'de yasaklı yolları da açmıyor.

| Site | Kalıp | Test | Sonuç |
|---|---|---|---|
| Koçtaş | `https://www.koctas.com.tr/search?text={q}` | `teflon+bant`, `sifon+contas%C4%B1` | Sayfa döndü. Başlıklar "teflon bant için Arama Sonucu" ve "sifon contası için Arama Sonucu"; meta açıklamada da sorgu doğru (Türkçe karakterler doğru çözülüyor). **Ürün adları görülemedi**: sonuç listesi JS ile yükleniyor ya da 120 bin karakterlik okuma sınırından sonra geliyor. Tarayıcıda çalışması çok olası ama ürün içeriği doğrulanmadı. |
| Koçtaş (alternatif) | `https://www.koctas.com.tr/search?q={q}` | `teflon+bant` | Sayfa döndü ama meta açıklamada sorgu "null". `text=` parametresi tercih edilmeli. |
| Koçtaş (kategori, arama değil) | `https://www.koctas.com.tr/bant/teflon-bant/c/105020008` | WebSearch sonucu | Teflon bant için resmi kategori sayfası. Sabit link olarak kullanılabilir. |
| Bauhaus TR | `https://www.bauhaus.com.tr/search?q={q}` | `teflon+bant` | **Test edilemedi**: robots.txt `/search?q` yolunu yasaklıyor, WebFetch açmadı. Kalıp robots.txt'deki `Disallow: /search?q` satırından çıkarıldı. robots.txt'de bir de `/searchprime?q` var. Ana sayfada arama formu metin olarak görünmedi. Doğrulanmamış kalıp. |
| Hepsiburada | `https://www.hepsiburada.com/ara?q={q}` | `teflon+bant`, `sifon+contas%C4%B1` | **Çalışıyor.** teflon bant: "36 / 999 ürün". İlk ürünler "UGR 10'lu Teflon Bant 12 mm x 10 m…", "MUHTELİF NALBURİYE Teflon Bant Büyük 19mm 12 metre", "Gram Teflon Bant … 10'lu Paket" (önbellek kopyası, 2026-10-22). sifon contası: başlık "şifon contası araması (775 ürün)", site yazımı düzeltti. Ürünler "Givy Lavabo Gideri Koku Önleyici Çekvalfli Adaptör Conta…", "İz Yapı 3'lü Adaptör Conta Lavabo Sifon Gider Contası". |
| Trendyol | `https://www.trendyol.com/sr?q={q}` | `teflon+bant` | **Test edilemedi**: robots.txt `/sr?` ve `/*?q=` yollarını yasaklıyor, WebFetch açmadı. Kalıp robots.txt'deki `Disallow: /sr?` satırıyla tutarlı. Doğrulanmamış. |

## Ortaklık (affiliate) programları — yalnızca kamuya açık bilgiler, katılım yapılmadı
- **Koçtaş:** Resmi sitede affiliate ya da satış ortaklığı programı bulunamadı. Benzer görünen sayfalar: "Koçtaş'ta Satıcı Ol" (pazaryeri satıcı başvurusu, affiliate değil) https://www.koctas.com.tr/koctasta-satici-ol ve "Toptan Satış" https://www.koctas.com.tr/toptan-satis. Promosyon linkleri Adjust takip yönlendirmesi kullanıyor (53xs.adj.st); bu bir ortaklık programı değil.
- **Bauhaus TR:** Ana sayfada affiliate ya da iş ortaklığı programı linki bulunamadı.
- **Hepsiburada:** "Link Gelir" adlı tavsiye/ortaklık sistemi basında yer aldı (2024; ör. webtekno, haberturk). Resmi hepsiburada.com tanıtım sayfası aramada bulunamadı. Üçüncü taraf ağlarda (cuelinks, flexoffers) Hepsiburada kampanyaları listeleniyor; bunlar resmi kaynak değil.
- **Trendyol:** "Trendyol Influencer Program (TrendFam)" — resmi sayfa https://www.trendyol.com/en/s/trendyol-influencer-program. Sayfaya göre en az 10 bin Instagram takipçili içerik üreticileri için; uygulamada koleksiyon oluşturup kişisel linkle %50 komisyon. Başvuru uygulama içinden yapılıyor, sayfada ayrı bir kayıt URL'si yok.
