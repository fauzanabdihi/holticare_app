// lib/screens/history_page.dart

import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Deteksi', style: TextStyle(color: Color(0xFF075F23), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: ListView.builder( 
        itemCount: 3, // Contoh data
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            child: ListTile(
              leading: const Icon(Icons.image, size: 50, color: Colors.grey),
              title: Text('Penyakit Antraknosa', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('26 Juli 2025, 14:30'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // TODO: Arahkan ke halaman detail riwayat
              },
            ),
          );
        },
      ),
    );
  }
}