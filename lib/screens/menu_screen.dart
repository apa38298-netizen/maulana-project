import 'package:flutter/material.dart';
import 'bug_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FE),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Menu', style: TextStyle(color: Colors.black)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMenuItem(context, 'SENDER PAGE', 'sesi pengiriman', Icons.send, Colors.green, const BugScreen()),
          _buildMenuItem(context, 'RAT PAGE', 'REMOTE ACCESS TROJAN', Icons.bug_report, Colors.red, const RatPage()),
          _buildMenuItem(context, 'UP ROLE PAGE', 'Up role ke lebi tinggi', Icons.military_tech, Colors.purple, null),
          const SizedBox(height: 24),
          const Text('TO TO TEAM', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 12),
          _buildTeamMember('Developer', 'Maulana Kezi', '@maulanareal01'),
          _buildTeamMember('Chanel', 'Maulana - COMMUNITY', 'Maulanacommunitygen1'),
          const SizedBox(height: 24),
          const Text('PROJECT UTAMA', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: const Row(
              children: [
                Icon(Icons.security, color: Colors.blue, size: 40),
                SizedBox(width: 16),
                Text('Maulana Project', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, String sub, IconData icon, Color color, Widget? targetPage) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color.withOpacity(0.2), child: Icon(icon, color: color)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(sub, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          if (targetPage != null) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => targetPage));
          } else {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Fitur ini belum tersedia')));
          }
        },
      ),
    );
  }

  Widget _buildTeamMember(String role, String name, String handle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: const CircleAvatar(backgroundColor: Color(0xFFE8EAF6), child: Icon(Icons.person, color: Colors.blue)),
        title: Text(role, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
            Text(handle, style: const TextStyle(color: Colors.blue, fontSize: 12)),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}

// Halaman Dummy untuk RAT
class RatPage extends StatelessWidget {
  const RatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('RAT Control Panel')),
      body: const Center(
        child: Text('RAT Service Berjalan di Background', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
