import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models.dart';
import '../data/repo.dart';
import 'guide.dart';

class ArizaTile extends StatelessWidget {
  final Ariza a;
  const ArizaTile(this.a, {super.key});
  @override
  Widget build(BuildContext context) => ListTile(
        title: Text(a.ad),
        subtitle: Text('${zorlukMetni(a.zorluk)} · ~${a.sureDk} dk'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GuideScreen(ariza: a))),
      );
}

String zorlukMetni(int z) => const {1: 'Kolay', 2: 'Orta', 3: 'Sabır ister'}[z] ?? '';

class CategoryScreen extends ConsumerWidget {
  final String kategori;
  const CategoryScreen({super.key, required this.kategori});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(veriProvider).requireValue.kategori(kategori);
    return Scaffold(
      appBar: AppBar(title: Text(kategoriler[kategori]!)),
      body: ListView(children: [for (final a in list) ArizaTile(a)]),
    );
  }
}

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});
  @override
  ConsumerState<SearchScreen> createState() => _SearchState();
}

class _SearchState extends ConsumerState<SearchScreen> {
  String q = '';
  @override
  Widget build(BuildContext context) {
    final sonuc = ref.watch(veriProvider).requireValue.ara(q);
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Arıza ara', border: InputBorder.none),
          onChanged: (s) => setState(() => q = s),
        ),
      ),
      body: q.trim().isNotEmpty && sonuc.isEmpty
          ? const Center(child: Text('Sonuç yok. Kategoriden seçmeyi dene.'))
          : ListView(children: [for (final a in sonuc) ArizaTile(a)]),
    );
  }
}
