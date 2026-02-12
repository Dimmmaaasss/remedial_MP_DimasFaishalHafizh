import 'package:flutter/material.dart';
import 'widgets/modern_item.dart'; // WAJIB: Pastikan path import ini benar

class RemedialPage extends StatefulWidget {
  const RemedialPage({super.key});

  @override
  State<RemedialPage> createState() => _RemedialPageState();
}

class _RemedialPageState extends State<RemedialPage> {
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          _isVisible = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Mobile Programming DimasFaishalHafizh',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.indigo, Colors.purpleAccent],
          ),
        ),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 800),
          opacity: _isVisible ? 1.0 : 0.0,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 120, 20, 20),
            children: [
              TweenAnimationBuilder(
                duration: const Duration(milliseconds: 800),
                tween: Tween<double>(begin: 0, end: 1),
                builder: (context, double value, child) {
                  return Transform.translate(
                    offset: Offset(0, 50 * (1 - value)),
                    child: Opacity(opacity: value, child: child),
                  );
                },
                child: _buildHeaderCard(),
              ),

              const SizedBox(height: 25),
              const Text(
                "Daftar Jawaban",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Divider(color: Colors.white54),
              const SizedBox(height: 10),

              // PERBAIKAN: Memanggil class ModernItem (bukan fungsi lokal)
              const ModernItem(
                no: 2,
                judul: 'Jelaskan Perbedaan Dart dan Flutter!',
                isi:
                    'Dart adalah bahasa pemrograman (engine), sedangkan Flutter adalah UI framework untuk membangun aplikasi.',
              ),
              const ModernItem(
                no: 3,
                judul: 'Jelaskan Sejarah Flutter?',
                isi:
                    'Dikenalkan Google tahun 2015 (Sky), rilis stabil 1.0 pada Desember 2018 sebagai solusi cross-platform.',
              ),
              const ModernItem(
                no: 4,
                judul: 'Sebutkan dan jelaskan kegunaan Komponen Layout!',
                isi:
                    'Row & Column (Linear), Container (Box model), Stack (Overlay), dan Expanded (Flexible sizing).',
              ),
              const ModernItem(
                no: 5,
                judul: 'Sebutkan Elemen Child pada List!',
                isi:
                    'Widget tunggal di dalam List; menggunakan properti "child" untuk widget tunggal atau "children" untuk koleksi widget.',
              ),
              const ModernItem(
                no: 6,
                judul: 'Hal Penting Desain Mobile!',
                isi:
                    'Prinsip keterbacaan, zona jangkauan jempol (thumb zone), kecepatan loading, dan konsistensi visual.',
              ),
              const ModernItem(
                no: 7,
                judul: 'Menu Aplikasi Mobile!',
                isi:
                    'Navigation Bar (bawah), Drawer (samping), Floating Action Button (utama), dan Tab Bar.',
              ),
              const ModernItem(
                no: 8,
                judul: 'Jenis Layout Flutter!',
                isi:
                    'Multi-child layout (Row/Column), Single-child layout (Center/Padding), dan Slivers (Scrolling kompleks).',
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: Colors.white.withOpacity(0.9),
      child: const Padding(
        padding: EdgeInsets.all(20.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.indigo,
              child: Icon(Icons.person, color: Colors.white, size: 35),
            ),
            SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dimas Faishal Hafizh',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Text('NIM: 202211005', style: TextStyle(color: Colors.grey)),
                Text('Kelas: TI22K1', style: TextStyle(color: Colors.grey)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
