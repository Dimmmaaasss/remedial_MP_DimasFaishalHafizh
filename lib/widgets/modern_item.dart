import 'package:flutter/material.dart';

class ModernItem extends StatelessWidget {
  final int no;
  final String judul;
  final String isi;

  const ModernItem({
    super.key,
    required this.no,
    required this.judul,
    required this.isi,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white24),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.white24,
          child: Text('$no', style: const TextStyle(color: Colors.white)),
        ),
        title: Text(
          judul,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(isi, style: const TextStyle(color: Colors.white70)),
        contentPadding: const EdgeInsets.all(15),
      ),
    );
  }
}
