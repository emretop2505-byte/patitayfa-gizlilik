# Arıza kaydı şeması (her kategori dosyası: arizalar/<kategori>.json = bu nesnelerin dizisi)
{
 "id": "MSL001",                      // _LISTE.csv'deki id, değiştirme
 "kategori": "musluk",
 "ad": "…",                           // _LISTE.csv'deki ad
 "foto_ipuclari": ["…"],              // yapay zekânın fotoğraf/videoda göreceği işaretler (2-4 madde)
 "benzer_arizalar": ["MSL005"],       // karışabilecek kayıtlar (yoksa [])
 "zorluk": 1,                         // 1 kolay, 2 orta, 3 sabır ister
 "sure_dk": 20,                       // yaklaşık, deneyimsiz biri için
 "guvenlik": "dusuk",                 // dusuk | su_kapat | elektrik_kapat | cihaz_fisten_cek
 "malzemeler": [ {"ad":"Lavabo bataryası kartuşu 35 mm","miktar":"1 adet","not":"Eskisini mağazaya götür, aynısını al","arama":"batarya kartuşu 35 mm"} ],
 "aletler": ["Yıldız tornavida", "Alyan anahtar seti"],
 "uyarilar": ["…"],                   // kırmızı kutu; kısa
 "adimlar": ["1. cümle…", "…"],       // 5-12 adım, numarasız düz metin dizi elemanları
 "ustaya_git": ["…"],                 // ne zaman durup usta çağırmalı (2-4 madde)
 "kontrol": "…",                      // iş bitince nasıl anlaşılır
 "riskli_yonlendirme": null           // bu fotoğraf riskli bir işe benziyorsa ilgili RSK id'si, yoksa null
}
Fiyat YOK. Marka YOK (genel ürün adı). "arama" alanı mağaza sitesinde arama yapılacak 2-4 kelimelik Türkçe terim.
