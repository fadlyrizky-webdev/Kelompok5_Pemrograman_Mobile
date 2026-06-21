import 'package:flutter/material.dart';

class CreateRecipeScreen extends StatefulWidget {
  const CreateRecipeScreen({super.key});

  @override
  State<CreateRecipeScreen> createState() => _CreateRecipeScreenState();
}

class _CreateRecipeScreenState extends State<CreateRecipeScreen> {
  // Controller untuk list bahan-bahan secara dinamis
  final List<Map<String, TextEditingController>> _ingredients = [
    {
      'name': TextEditingController(text: 'Ayam'),
      'qty': TextEditingController(text: '250gr'),
    },
    {
      'name': TextEditingController(text: 'Wortel'),
      'qty': TextEditingController(text: '150gr'),
    },
  ];

  // Fungsi menambah baris bahan
  void _addIngredient() {
    setState(() {
      _ingredients.add({
        'name': TextEditingController(),
        'qty': TextEditingController(),
      });
    });
  }

  // Fungsi menghapus baris bahan
  void _removeIngredient(int index) {
    setState(() {
      _ingredients.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Buat Resep',
          style: TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_horiz, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            
            // 1. SEKSI UPLOAD GAMBAR
            Stack(
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    image: const DecorationImage(
                      image: NetworkImage('https://images.unsplash.com/photo-1547592166-23ac45744acd?w=500'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 15,
                  right: 15,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.attach_file, color: Color(0xFFE23E3E), size: 20),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),

            // 2. INPUT NAMA RESEP
            TextField(
              decoration: InputDecoration(
                hintText: 'Ayam Sayur',
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: Color(0xFFE23E3E)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 3. OPSI PORSI & WAKTU
            _buildOptionTile(Icons.group_outlined, 'Serves', '01'),
            _buildOptionTile(Icons.timer_outlined, 'waktu masak', '45 min'),
            
            const SizedBox(height: 25),

            // 4. SEKSI BAHAN-BAHAN (INGREDIENTS)
            const Text(
              'Ingredients',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            // List Bahan Dinamis
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _ingredients.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      // Input Nama Bahan
                      Expanded(
                        flex: 3,
                        child: TextField(
                          controller: _ingredients[index]['name'],
                          decoration: _ingredientInputDecoration('Item name'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Input Jumlah
                      Expanded(
                        flex: 2,
                        child: TextField(
                          controller: _ingredients[index]['qty'],
                          decoration: _ingredientInputDecoration('Quantity'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Tombol Hapus/Tambah
                      GestureDetector(
                        onTap: () => _removeIngredient(index),
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black54),
                          ),
                          child: const Icon(Icons.remove, size: 18),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            // Tombol Tambah Bahan Baru
            TextButton.icon(
              onPressed: _addIngredient,
              icon: const Icon(Icons.add, color: Colors.black),
              label: const Text(
                'Add new Ingredient',
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 40),

            // 5. TOMBOL SIMPAN
            ElevatedButton(
              onPressed: () {
                // Logika simpan resep
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE23E3E),
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Text(
                'Simpan Resepku',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // Widget bantuan untuk Porsi & Waktu
  Widget _buildOptionTile(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFE23E3E), size: 28),
          const SizedBox(width: 15),
          Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          const Spacer(),
          Text(value, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
          const SizedBox(width: 10),
          const Icon(Icons.arrow_forward, size: 20, color: Colors.black),
        ],
      ),
    );
  }

  // Style input untuk kolom bahan
  InputDecoration _ingredientInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
    );
  }
}