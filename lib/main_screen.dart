import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'saved_recipe_screen.dart';
import 'create_recipe_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  
  // Daftar halaman untuk setiap Tab di Bottom Navigation
  final List<Widget> _screens = [
    const HomeScreen(),          // Index 0: Eksplor / Home
    const SavedRecipeScreen(),   // Index 1: Bookmark / Tersimpan
    const NotificationScreen(),  // Index 2: Notifikasi
    const ProfileScreen(),       // Index 3: Profil
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      
      // =========================================================
      // WIDGET FLOATING ACTION BUTTON & BOTTOM SHEET
      // =========================================================
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        height: 65,
        width: 65,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE23E3E).withOpacity(0.4),
              spreadRadius: 2, blurRadius: 12, offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          backgroundColor: const Color(0xFFE23E3E),
          elevation: 0,
          shape: const CircleBorder(),
          onPressed: () {
            // === KODE LENGKAP MEMUNCULKAN BOTTOM SHEET ===
            showModalBottomSheet(
              context: context,
              isScrollControlled: true, // Agar sheet bisa disesuaikan tingginya dengan baik
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
              ),
              backgroundColor: Colors.white,
              builder: (BuildContext context) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 20, top: 15, left: 20, right: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min, // Tinggi menyesuaikan isi konten
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Garis indikator di atas sheet
                      Center(
                        child: Container(
                          width: 50, height: 5,
                          decoration: BoxDecoration(
                            color: Colors.grey[300], 
                            borderRadius: BorderRadius.circular(10)
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),
                      const Text(
                        'Buat Sesuatu', 
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)
                      ),
                      const SizedBox(height: 20),
                      
                      // Pilihan 1: Buat Resep Baru
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.red[50], 
                            shape: BoxShape.circle
                          ),
                          child: const Icon(Icons.restaurant_menu, color: Color(0xFFE23E3E), size: 28),
                        ),
                        title: const Text('Tulis Resep Baru', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        subtitle: const Text('Bagikan resep andalanmu ke komunitas', style: TextStyle(color: Colors.grey, fontSize: 13)),
                        onTap: () {
                          Navigator.pop(context); // Menutup Bottom Sheet
                          // Navigasi ke halaman form buat resep
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const CreateRecipeScreen()));
                        },
                      ),
                      const SizedBox(height: 10),
                      
                      // Pilihan 2: Unggah Video Masak
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.orange[50], 
                            shape: BoxShape.circle
                          ),
                          child: const Icon(Icons.video_call, color: Colors.orange, size: 28),
                        ),
                        title: const Text('Unggah Video Masak', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        subtitle: const Text('Bagikan tutorial masak secara interaktif', style: TextStyle(color: Colors.grey, fontSize: 13)),
                        onTap: () {
                          Navigator.pop(context); // Menutup Bottom Sheet
                          // Bisa diarahkan ke halaman upload video nanti
                        },
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                );
              },
            );
            // ==================================================
          },
          child: const Icon(Icons.add, color: Colors.white, size: 32),
        ),
      ),
      
      // =========================================================
      // WIDGET BOTTOM NAVIGATION BAR
      // =========================================================
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 10.0,
        elevation: 15,
        shadowColor: Colors.black.withOpacity(0.5),
        child: SizedBox(
          height: 65,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildNavItem(icon: Icons.home_outlined, activeIcon: Icons.home, index: 0),
                _buildNavItem(icon: Icons.bookmark_border, activeIcon: Icons.bookmark, index: 1),
                const SizedBox(width: 48), // Ruang kosong untuk tombol '+' di tengah
                _buildNavItem(icon: Icons.notifications_none, activeIcon: Icons.notifications, index: 2),
                _buildNavItem(icon: Icons.person_outline, activeIcon: Icons.person, index: 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // =========================================================
  // HELPER WIDGET UNTUK IKON NAVIGASI (Dengan Animasi)
  // =========================================================
  Widget _buildNavItem({required IconData icon, required IconData activeIcon, required int index}) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 50,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              child: Icon(
                isSelected ? activeIcon : icon,
                color: isSelected ? const Color(0xFFE23E3E) : Colors.grey.shade400,
                size: isSelected ? 28 : 24,
              ),
            ),
            const SizedBox(height: 4),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: isSelected ? 1.0 : 0.0,
              child: Container(
                height: 4, width: 4,
                decoration: const BoxDecoration(color: Color(0xFFE23E3E), shape: BoxShape.circle),
              ),
            ),
          ],
        ),
      ),
    );
  }
}