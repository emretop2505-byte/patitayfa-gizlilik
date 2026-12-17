import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models.dart';
import '../data/repo.dart';
import 'lists.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final veri = ref.watch(veriProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Onarıver')),
      body: veri.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Veri yüklenemedi: $e')),
        data: (v) => ListView(padding: const EdgeInsets.all(16), children: [
          TextField(
            key: const Key('arama'),
            readOnly: true,
            decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search), hintText: 'Arıza ara (ör. musluk damlatıyor)', border: OutlineInputBorder()),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen())),
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 2.4,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            children: [
              for (final e in kategoriler.entries)
                FilledButton.tonal(
                  onPressed: () => Navigator.push(
                      context, MaterialPageRoute(builder: (_) => CategoryScreen(kategori: e.key))),
                  child: Text('${e.value} (${v.kategori(e.key).length})', textAlign: TextAlign.center),
                ),
            ],
          ),
        ]),
      ),
    );
  }
}
