// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:remedial_mp_dimasfaishalhafizh/remedial_page.dart';
import 'package:remedial_mp_dimasfaishalhafizh/widgets/modern_item.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Remedial Mobile Programming',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const RemedialPage(),
    );
  }
}
