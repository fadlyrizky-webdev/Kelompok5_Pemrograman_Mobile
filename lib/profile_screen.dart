import 'package:flutter/material.dart';
import 'edit_profile_screen.dart'; 
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notifikasi = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // Mencegah munculnya panah back (bug fix)
        title: const Text('Profil Saya', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_horiz), 
            onSelected: (String value) {
              if (value == 'edit') {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const EditProfileScreen()));
              } else if (value == 'keluar') {
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const LoginScreen()), (route) => false);
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(value: 'edit', child: Text('Edit Profil')),
              const PopupMenuDivider(),
              const PopupMenuItem<String>(value: 'keluar', child: Text('Keluar', style: TextStyle(color: Colors.red))),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const CircleAvatar(
              radius: 50, 
              backgroundColor: Color(0xFFE23E3E), 
              child: Text('N', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold))
            ),
            const SizedBox(height: 10),
            const Text('Niki Samantha', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text('Jakarta, Indonesia', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStat('12', 'Resep'),
                _buildStat('1.2K', 'Pengikut'),
                _buildStat('120', 'Mengikuti'),
              ],
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Pengaturan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Notifikasi Push', style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text('Dapatkan info saat kreator favoritmu memposting resep', style: TextStyle(fontSize: 12)),
                    value: _notifikasi,
                    activeColor: const Color(0xFFE23E3E),
                    onChanged: (val) => setState(() => _notifikasi = val),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String number, String label) {
    return Column(
      children: [
        Text(number, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}