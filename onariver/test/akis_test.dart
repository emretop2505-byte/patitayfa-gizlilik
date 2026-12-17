import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onariver/main.dart';

void main() {
  testWidgets('Kabul 2: çevrimdışı kategori → rehber → adımlar', (t) async {
    await t.runAsync(() async {
      await t.pumpWidget(const ProviderScope(child: OnariverApp()));
      await Future.delayed(const Duration(milliseconds: 500));
    });
    await t.pumpAndSettle();
    await t.tap(find.textContaining('Musluk ('));
    await t.pumpAndSettle();
    await t.tap(find.textContaining('Tek kollu lavabo bataryası'));
    await t.pumpAndSettle();
    expect(find.text('Uyarılar'), findsOneWidget);
    await t.tap(find.text('Adımlar'));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const Key('basla')));
    await t.pumpAndSettle();
    expect(find.text('Adım 1 / 12'), findsOneWidget);
    await t.tap(find.byKey(const Key('ileri')));
    await t.pumpAndSettle();
    expect(find.text('Adım 2 / 12'), findsOneWidget);
  });
}
