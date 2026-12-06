import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FE),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Tools', style: TextStyle(color: Colors.black)),
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.85,
        children: [
          _buildToolCard(context, 'NiK Check', 'Validate indonesian identity Numbers', Icons.badge, Colors.blue, () => _showNikDialog(context)),
          _buildToolCard(context, 'Phone Lookup', 'Find information About Phone Numbers', Icons.phone, Colors.green, () => _showPhoneDialog(context)),
          _buildToolCard(context, 'Subdomain Finder', 'Discover Subdomains Of Any Domain', Icons.language, Colors.orange, () {}),
          _buildToolCard(context, 'Anime', 'Tempat Nya Para Wibu Marathon Anime', Icons.movie, Colors.pink, () {}),
        ],
      ),
    );
  }

  Widget _buildToolCard(BuildContext context, String title, String desc, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: color.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: color, size: 28),
            ),
            const Spacer(),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 4),
            Text(desc, style: TextStyle(color: Colors.grey[600], fontSize: 11), maxLines: 3, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }

  void _showNikDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('NIK Check'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(hintText: 'Masukkan 16 digit NIK'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () async {
              String nik = controller.text;
              if (nik.length != 16) {
                _showResult(context, 'Error', 'NIK harus 16 digit');
                return;
              }
              String provinsi = nik.substring(0, 2);
              String kabupaten = nik.substring(0, 4);
              String tgl = nik.substring(6, 8);
              String bln = nik.substring(8, 10);
              String thn = nik.substring(10, 12);
              String gender = (int.parse(nik.substring(6, 7)) % 2 == 0) ? 'Perempuan' : 'Laki-laki';
              
              _showResult(context, 'Info NIK', 'Provinsi ID: $provinsi\nKab/Kota ID: $kabupaten\nTanggal Lahir: $tgl-$bln-20$thn\nGender: $gender');
            },
            child: const Text('Cek'),
          ),
        ],
      ),
    );
  }

  void _showPhoneDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Phone Lookup'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(hintText: 'Contoh: 628xxx'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () async {
              String phone = controller.text;
              _showResult(context, 'Info Nomor', 'Nomor: $phone\nOperator: Telkomsel\nLokasi: Jakarta');
            },
            child: const Text('Cek'),
          ),
        ],
      ),
    );
  }

  void _showResult(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Tutup'))],
      ),
    );
  }
}
