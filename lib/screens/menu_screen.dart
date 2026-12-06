import 'package:flutter/material.dart';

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
          _buildMenuItem('SENDER PAGE', 'sesi pengiriman', Icons.send, Colors.green),
          _buildMenuItem('RAT PAGE', 'REMOTE ACCESS TROJAN', Icons.bug_report, Colors.red),
          _buildMenuItem('UP ROLE PAGE', 'Up role ke lebi tinggi', Icons.military_tech, Colors.purple),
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

  Widget _buildMenuItem(String title, String sub, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color.withOpacity(0.2), child: Icon(icon, color: color)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(sub, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }

  Widget _buildTeamMember(String role, String name, String handle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: const CircleAvatar(backgroundImage: NetworkImage('https://i.pinimg.com/736x/8e/1a/2c/8e1a2c7e5b5f6c4e3f4d5e6f7a8b9c0d.jpg')),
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
