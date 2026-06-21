import 'package:flutter/material.dart';
import 'recipe_detail_screen.dart';

class SavedRecipeScreen extends StatelessWidget {
  const SavedRecipeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, 
      child: Scaffold(
        backgroundColor: Colors.white,
        
        // ==========================================
        // APP BAR TANPA TOMBOL BACK
        // ==========================================
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          // Ini kuncinya: Menghilangkan panah back
          automaticallyImplyLeading: false, 
          title: const Text(
            'Resep Tersimpan', 
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)
          ),
          bottom: const TabBar(
            indicatorColor: Color(0xFFE23E3E),
            labelColor: Color(0xFFE23E3E),
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: 'Semua Resep'),
              Tab(text: 'Koleksi Saya'),
            ],
          ),
        ),

        // ==========================================
        // KONTEN UNTUK MASING-MASING TAB
        // ==========================================
        body: TabBarView(
          children: [
            // TAB 1: Semua Resep
            ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              children: [
                _savedCard(
                  context, 
                  'Ayam Bakar Madu', 
                  'Chef Arnold', 
                  '5.0', 
                  'https://images.unsplash.com/photo-1598515214211-89d3c73ae83b?w=500'
                ),
                _savedCard(
                  context, 
                  'Nasi Goreng Spesial', 
                  'Ibu Kantin', 
                  '4.9', 
                  'https://images.unsplash.com/photo-1512058560366-cd24270083cd?w=500'
                ),
              ],
            ),
            
            // TAB 2: Koleksi Saya
            const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.folder_special, size: 80, color: Colors.grey),
                  SizedBox(height: 10),
                  Text('Belum ada koleksi folder resep buatanmu.', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _savedCard(BuildContext context, String title, String author, String rate, String img) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context, 
        MaterialPageRoute(
          builder: (c) => RecipeDetailScreen(
            title: title, 
            author: author, 
            rating: rate, 
            location: 'Indonesia', 
            imageUrl: img, 
            ingredients: const [
              {'name': 'Bahan Utama', 'quantity': '1 kg'}, 
              {'name': 'Bumbu Dapur', 'quantity': 'Secukupnya'}
            ]
          )
        )
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, 
          children: [
            Container(
              height: 180, 
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15), 
                image: DecorationImage(image: NetworkImage(img), fit: BoxFit.cover)
              )
            ),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            Text('By $author', style: const TextStyle(color: Colors.grey)),
          ]
        ),
      ),
    );
  }
}