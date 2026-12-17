import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/home.dart';

void main() => runApp(const ProviderScope(child: OnariverApp()));

class OnariverApp extends StatelessWidget {
  const OnariverApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Onarıver',
        debugShowCheckedModeBanner: false,
        locale: const Locale('tr'),
        theme: ThemeData(colorSchemeSeed: const Color(0xFFE8772E), useMaterial3: true),
        home: const HomeScreen(),
      );
}
