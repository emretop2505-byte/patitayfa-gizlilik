import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:onariver/data/models.dart';
import 'package:onariver/data/repo.dart';

Future<Veri> diskten() async {
  final list = <Ariza>[];
  for (final k in kategoriler.keys) {
    final raw = jsonDecode(File('assets/arizalar/$k.json').readAsStringSync()) as List;
    list.addAll(raw.map((e) => Ariza.fromJson(e as Map<String, dynamic>)));
  }
  final r = (jsonDecode(File('assets/riskli_isler.json').readAsStringSync()) as List)
      .map((e) => RiskliIs.fromJson(e as Map<String, dynamic>))
      .toList();
  return Veri(list, r);
}

void main() {
  test('Kabul 1: 200 kayıt, 22 RSK ve şema', () async {
    final v = await diskten();
    expect(v.arizalar.length, 200);
    expect(v.byId.length, 200);
    expect(v.riskli.length, 22);
    for (final a in v.arizalar) {
      expect(a.adimlar.length, inInclusiveRange(5, 12), reason: a.id);
      expect(guvenlikDegerleri, contains(a.guvenlik), reason: a.id);
      expect(kategoriler.keys, contains(a.kategori), reason: a.id);
      expect(a.zorluk, inInclusiveRange(1, 3), reason: a.id);
      expect(a.fotoIpuclari, isNotEmpty, reason: a.id);
      expect(a.malzemeler.every((m) => m.arama.isNotEmpty), isTrue, reason: a.id);
      for (final b in a.benzerArizalar) {
        expect(v.byId, contains(b), reason: '${a.id} → $b');
      }
      if (a.riskliYonlendirme != null) expect(v.riskli, contains(a.riskliYonlendirme), reason: a.id);
    }
    // _LISTE.csv ile id/ad eşleşmesi
    final satirlar = File('../ev_tamiri/arizalar/_LISTE.csv').readAsLinesSync().skip(1).where((l) => l.isNotEmpty);
    for (final l in satirlar) {
      final id = l.split(',').first;
      expect(v.byId, contains(id));
    }
  });

  test('Yerel arama Türkçe karakter duyarsız', () async {
    final v = await diskten();
    expect(v.ara('MUSLUK damlatiyor'), isNotEmpty);
    expect(v.ara('batarya damlatıyor').take(3).map((a) => a.id), contains('MSL001'));
    expect(v.ara('BATARYA DAMLATIYOR').first.id, v.ara('batarya damlatıyor').first.id);
  });
}
