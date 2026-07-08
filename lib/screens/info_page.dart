// lib/screens/info_page.dart

import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar penyakit (data statis)
    final List<String> diseases = [
      'Antraknosa (Patek)',
      'Virus Kuning',
      'Layu Fusarium',
      'Bercak Daun'
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Informasi Penyakit', style: TextStyle(color: Color(0xFF075F23), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: ListView.builder(
        itemCount: diseases.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            child: ListTile(
              title: Text(diseases[index], style: TextStyle(fontWeight: FontWeight.bold)),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // TODO: Arahkan ke halaman detail penyakit dan solusinya
              },
            ),
          );
        },
      ),
    );
  }
}