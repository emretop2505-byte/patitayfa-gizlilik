import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'models.dart';

class Veri {
  final List<Ariza> arizalar;
  final Map<String, Ariza> byId;
  final Map<String, RiskliIs> riskli;
  Veri(this.arizalar, List<RiskliIs> r)
      : byId = {for (final a in arizalar) a.id: a},
        riskli = {for (final x in r) x.id: x};

  List<Ariza> kategori(String k) => arizalar.where((a) => a.kategori == k).toList();

  List<Ariza> ara(String sorgu) {
    final terimler = normalize(sorgu).split(' ').where((t) => t.isNotEmpty).toList();
    if (terimler.isEmpty) return [];
    // Ön ek eşleşmesi (çekim ekleri için), en çok terimi tutan kayıtlar önce.
    final puanli = <(Ariza, int)>[];
    for (final a in arizalar) {
      final ad = normalize(a.ad).split(' ').toSet();
      final ipucu = normalize(a.fotoIpuclari.join(' ')).split(' ').toSet();
      var p = 0;
      for (final t in terimler) {
        final kok = t.length > 4 ? t.substring(0, t.length - 1) : t;
        if (ad.any((w) => w.startsWith(kok))) {
          p += 3;
        } else if (ipucu.any((w) => w.startsWith(kok))) {
          p += 1;
        }
      }
      if (p > 0) puanli.add((a, p));
    }
    puanli.sort((x, y) => y.$2.compareTo(x.$2));
    return puanli.map((e) => e.$1).toList();
  }

  static Future<Veri> yukle(AssetBundle b) async {
    final list = <Ariza>[];
    for (final k in kategoriler.keys) {
      final raw = jsonDecode(await b.loadString('assets/arizalar/$k.json')) as List;
      list.addAll(raw.map((e) => Ariza.fromJson(e as Map<String, dynamic>)));
    }
    final r = (jsonDecode(await b.loadString('assets/riskli_isler.json')) as List)
        .map((e) => RiskliIs.fromJson(e as Map<String, dynamic>))
        .toList();
    return Veri(list, r);
  }
}

/// Türkçe büyük/küçük harf ve aksan duyarsız arama için sadeleştirme.
String normalize(String s) {
  const m = {'I': 'ı', 'İ': 'i', 'ç': 'c', 'ğ': 'g', 'ı': 'i', 'ö': 'o', 'ş': 's', 'ü': 'u', 'â': 'a', 'î': 'i', 'û': 'u'};
  final buf = StringBuffer();
  for (final ch in s.split('')) {
    var c = m[ch] ?? ch;
    c = c.toLowerCase();
    c = m[c] ?? c;
    buf.write(RegExp(r'[a-z0-9]').hasMatch(c) ? c : ' ');
  }
  return buf.toString();
}

final veriProvider = FutureProvider<Veri>((ref) => Veri.yukle(rootBundle));
