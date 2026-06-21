import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // Mencegah munculnya panah back (bug fix)
        title: const Text('Notifikasi', style: TextStyle(fontWeight: FontWeight.bold)), 
        actions: const [Icon(Icons.tune), SizedBox(width: 20)]
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _notifFilter('Semua', true),
                _notifFilter('Belum Dibaca', false),
                _notifFilter('Dibaca', false),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                const Padding(padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10), child: Text('Hari Ini', style: TextStyle(fontWeight: FontWeight.bold))),
                _notifItem('Resep baru!', 'Jangan lupa cek resep andalan hari ini yang mungkin kamu suka.', true),
                _notifItem('Coba resep tersimpan', 'Saatnya mencoba memasak resep yang sudah kamu simpan.', true),
                const Padding(padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10), child: Text('Kemarin', style: TextStyle(fontWeight: FontWeight.bold))),
                _notifItem('Niki memposting resep', 'Niki Samantha baru saja memposting resep Sushi Salmon.', false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _notifFilter(String label, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(color: active ? const Color(0xFFE23E3E) : Colors.transparent, borderRadius: BorderRadius.circular(10)),
      child: Text(label, style: TextStyle(color: active ? Colors.white : const Color(0xFFE23E3E), fontSize: 12)),
    );
  }

  Widget _notifItem(String title, String sub, bool isNew) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(15)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.green[50], borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.description, color: Colors.green, size: 20)),
          const SizedBox(width: 15),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), if (isNew) const Padding(padding: EdgeInsets.only(left: 5), child: Icon(Icons.circle, color: Colors.red, size: 8))]), const SizedBox(height: 5), Text(sub, style: const TextStyle(color: Colors.grey, fontSize: 12))])),
        ],
      ),
    );
  }
}