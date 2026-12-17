class Malzeme {
  final String ad, miktar, not, arama;
  Malzeme.fromJson(Map<String, dynamic> j)
      : ad = j['ad'] as String,
        miktar = (j['miktar'] ?? '') as String,
        not = (j['not'] ?? '') as String,
        arama = (j['arama'] ?? '') as String;
}

class Ariza {
  final String id, kategori, ad, guvenlik, kontrol;
  final List<String> fotoIpuclari, benzerArizalar, aletler, uyarilar, adimlar, ustayaGit;
  final int zorluk, sureDk;
  final List<Malzeme> malzemeler;
  final String? riskliYonlendirme;

  static List<String> _l(dynamic v) => (v as List).cast<String>();

  Ariza.fromJson(Map<String, dynamic> j)
      : id = j['id'] as String,
        kategori = j['kategori'] as String,
        ad = j['ad'] as String,
        guvenlik = j['guvenlik'] as String,
        kontrol = j['kontrol'] as String,
        fotoIpuclari = _l(j['foto_ipuclari']),
        benzerArizalar = _l(j['benzer_arizalar']),
        aletler = _l(j['aletler']),
        uyarilar = _l(j['uyarilar']),
        adimlar = _l(j['adimlar']),
        ustayaGit = _l(j['ustaya_git']),
        zorluk = j['zorluk'] as int,
        sureDk = j['sure_dk'] as int,
        malzemeler = (j['malzemeler'] as List)
            .map((e) => Malzeme.fromJson(e as Map<String, dynamic>))
            .toList(),
        riskliYonlendirme = j['riskli_yonlendirme'] as String?;
}

class RiskliIs {
  final String id, ad, yonlendirme;
  final String? mesaj;
  RiskliIs.fromJson(Map<String, dynamic> j)
      : id = j['id'] as String,
        ad = j['ad'] as String,
        yonlendirme = j['yonlendirme'] as String,
        mesaj = j['mesaj'] as String?;
}

const guvenlikDegerleri = {'dusuk', 'su_kapat', 'elektrik_kapat', 'cihaz_fisten_cek'};

/// Kategori anahtarı → görünen ad ve sıra.
const kategoriler = <String, String>{
  'musluk': 'Musluk',
  'klozet': 'Klozet',
  'gider': 'Gider',
  'dus': 'Duş',
  'tesisat': 'Tesisat',
  'silikon_fayans': 'Silikon ve fayans',
  'elektrik': 'Elektrik',
  'kapi': 'Kapı',
  'pencere_perde': 'Pencere ve perde',
  'mobilya': 'Mobilya',
  'duvar': 'Duvar',
  'zemin': 'Zemin',
  'beyaz_esya': 'Beyaz eşya',
  'diger': 'Diğer',
};
