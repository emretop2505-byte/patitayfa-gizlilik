import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models.dart';
import '../data/repo.dart';
import 'lists.dart';

class UyariKutusu extends StatelessWidget {
  final Color renk;
  final String baslik;
  final List<String> maddeler;
  const UyariKutusu({super.key, required this.renk, required this.baslik, required this.maddeler});
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: renk.withValues(alpha: 0.12),
            border: Border.all(color: renk, width: 2),
            borderRadius: BorderRadius.circular(8)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(baslik, style: TextStyle(fontWeight: FontWeight.bold, color: renk)),
          for (final m in maddeler) Padding(padding: const EdgeInsets.only(top: 4), child: Text('• $m')),
        ]),
      );
}

class GuideScreen extends ConsumerWidget {
  final Ariza ariza;
  const GuideScreen({super.key, required this.ariza});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final v = ref.watch(veriProvider).requireValue;
    final a = ariza;
    final rsk = a.riskliYonlendirme == null ? null : v.riskli[a.riskliYonlendirme];
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(a.ad, maxLines: 2),
          bottom: const TabBar(tabs: [Tab(text: 'Malzemeler'), Tab(text: 'Adımlar')]),
        ),
        body: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Column(children: [
              Row(children: [
                Chip(label: Text('Zorluk: ${zorlukMetni(a.zorluk)}')),
                const SizedBox(width: 8),
                Chip(label: Text('~${a.sureDk} dk')),
              ]),
              if (rsk != null)
                UyariKutusu(renk: Colors.amber.shade800, baslik: 'Eğer şuna benziyorsa DUR', maddeler: [rsk.ad]),
              UyariKutusu(renk: Colors.red, baslik: 'Uyarılar', maddeler: a.uyarilar),
            ]),
          ),
          Expanded(
            child: TabBarView(children: [
              ListView(padding: const EdgeInsets.all(16), children: [
                for (final m in a.malzemeler)
                  ListTile(
                    title: Text(m.ad),
                    subtitle: Text([m.miktar, m.not].where((s) => s.isNotEmpty).join(' · ')),
                  ),
                const Divider(),
                const Text('Aletler', style: TextStyle(fontWeight: FontWeight.bold)),
                for (final t in a.aletler) ListTile(leading: const Icon(Icons.build), title: Text(t)),
              ]),
              ListView(padding: const EdgeInsets.all(16), children: [
                FilledButton.icon(
                  key: const Key('basla'),
                  icon: const Icon(Icons.play_arrow),
                  label: Text('Adımları başlat (${a.adimlar.length} adım)'),
                  onPressed: () => Navigator.push(
                      context, MaterialPageRoute(builder: (_) => StepsScreen(ariza: a))),
                ),
                const SizedBox(height: 12),
                for (var i = 0; i < a.adimlar.length; i++)
                  ListTile(leading: CircleAvatar(child: Text('${i + 1}')), title: Text(a.adimlar[i])),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}

class StepsScreen extends StatefulWidget {
  final Ariza ariza;
  const StepsScreen({super.key, required this.ariza});
  @override
  State<StepsScreen> createState() => _StepsState();
}

class _StepsState extends State<StepsScreen> {
  final pc = PageController();
  int sayfa = 0;
  @override
  Widget build(BuildContext context) {
    final a = widget.ariza;
    final toplam = a.adimlar.length + 1; // son sayfa: bitiş
    return Scaffold(
      appBar: AppBar(title: Text(sayfa < a.adimlar.length ? 'Adım ${sayfa + 1} / ${a.adimlar.length}' : 'Bitti mi?')),
      body: PageView.builder(
        controller: pc,
        itemCount: toplam,
        onPageChanged: (i) => setState(() => sayfa = i),
        itemBuilder: (_, i) => i < a.adimlar.length
            ? Padding(
                padding: const EdgeInsets.all(24),
                child: Center(
                  child: SingleChildScrollView(
                    child: Text(a.adimlar[i], style: const TextStyle(fontSize: 28, height: 1.35)),
                  ),
                ),
              )
            : ListView(padding: const EdgeInsets.all(24), children: [
                const Text('Nasıl anlarım?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text(a.kontrol, style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 16),
                UyariKutusu(renk: Colors.deepOrange, baslik: 'Ne zaman dur, ustaya git', maddeler: a.ustayaGit),
              ]),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            if (sayfa > 0)
              OutlinedButton(
                  onPressed: () => pc.previousPage(duration: const Duration(milliseconds: 250), curve: Curves.easeOut),
                  child: const Text('Geri')),
            const Spacer(),
            if (sayfa < toplam - 1)
              FilledButton(
                  key: const Key('ileri'),
                  onPressed: () => pc.nextPage(duration: const Duration(milliseconds: 250), curve: Curves.easeOut),
                  child: const Text('İleri')),
          ]),
        ),
      ),
    );
  }
}
