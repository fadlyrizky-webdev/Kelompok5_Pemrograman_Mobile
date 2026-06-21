import 'package:flutter/material.dart';
import 'recipe_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategory = 1;
  final List<String> _categories = ['Salad', 'Sarapan', 'Hidangan Pembuka', 'Mie'];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, 
      child: Scaffold(
        backgroundColor: Colors.white,

        // ==========================================
        // APP BAR & TABS BAR
        // ==========================================
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Selamat Datang! 👋', style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
              Text('Siap untuk memasak hari ini?', style: TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications_none, color: Colors.black),
              onPressed: () {},
            ),
            const Padding(
              padding: EdgeInsets.only(right: 15),
              child: CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=5'),
              ),
            ),
          ],
          bottom: const TabBar(
            indicatorColor: Color(0xFFE23E3E),
            labelColor: Color(0xFFE23E3E),
            unselectedLabelColor: Colors.grey,
            labelStyle: TextStyle(fontWeight: FontWeight.bold),
            tabs: [
              Tab(text: 'Eksplor'),
              Tab(text: 'Rekomendasi'),
            ],
          ),
        ),

        // ==========================================
        // NAVIGATION DRAWER (MENU SAMPING)
        // ==========================================
        drawer: Drawer(
          backgroundColor: Colors.white,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Color(0xFFE23E3E)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CircleAvatar(radius: 30, backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=5')),
                    SizedBox(height: 10),
                    Text('Niki Samantha', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('niki@email.com', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  ],
                ),
              ),
              ListTile(leading: const Icon(Icons.settings), title: const Text('Pengaturan'), onTap: () => Navigator.pop(context)),
              ListTile(leading: const Icon(Icons.help_outline), title: const Text('Pusat Bantuan'), onTap: () => Navigator.pop(context)),
              const Divider(),
              ListTile(leading: const Icon(Icons.logout, color: Colors.red), title: const Text('Keluar', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)), onTap: () => Navigator.pop(context)),
            ],
          ),
        ),

        // ==========================================
        // BODY (TAB BAR VIEW)
        // ==========================================
        body: TabBarView(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  const Text('Temukan resep terbaik\nuntuk memasak!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 20),
                  
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Cari resep...', prefixIcon: const Icon(Icons.search), filled: true, fillColor: Colors.grey[50], 
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey[300]!)),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey[300]!)),
                    )
                  ),
                  const SizedBox(height: 25),

                  _titleSection('Sedang trend🔥'),
                  const SizedBox(height: 15),
                  SizedBox(
                    height: 230,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _trendCard(context, 'Sushi Salmon Rumahan', 'Niki Samantha', '4.5', 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=500', [{'name': 'Salmon Segar', 'quantity': '200g'}, {'name': 'Nasi Sushi', 'quantity': '1 bowl'}]),
                        _trendCard(context, 'Ramen Kuah Pedas', 'Troy Smith', '4.8', 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=500', [{'name': 'Mie Ramen', 'quantity': '150g'}, {'name': 'Bubuk Cabai', 'quantity': '2 sdm'}]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  _titleSection('Kategori populer'),
                  const SizedBox(height: 15),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(_categories.length, (i) => Padding(
                        padding: const EdgeInsets.only(right: 10), 
                        child: ChoiceChip(
                          label: Text(_categories[i]), selected: _selectedCategory == i, 
                          onSelected: (v) => setState(() => _selectedCategory = i), 
                          selectedColor: const Color(0xFFE23E3E), 
                          labelStyle: TextStyle(color: _selectedCategory == i ? Colors.white : const Color(0xFFE23E3E)),
                          side: BorderSide.none, backgroundColor: const Color(0xFFFDECEE),
                        )
                      ))
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  Row(
                    children: [
                      _gridCard(context, 'Sweetcorn Salad', '10 Min', 'https://images.unsplash.com/photo-1552611052-33e04de081de?w=400'),
                      const SizedBox(width: 15),
                      _gridCard(context, 'Cheese Salad', '20 Min', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400'),
                    ],
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
            const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.restaurant, size: 60, color: Colors.grey),
                  SizedBox(height: 10),
                  Text('Rekomendasi resep khusus untukmu!', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _titleSection(String t) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween, 
    children: [Text(t, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), const Text('Lihat Semua', style: TextStyle(color: Color(0xFFE23E3E), fontWeight: FontWeight.bold))]
  );

  Widget _trendCard(BuildContext context, String title, String author, String rate, String img, List<Map<String, String>> ing) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => RecipeDetailScreen(title: title, author: author, rating: rate, location: 'Jakarta', imageUrl: img, ingredients: ing))),
      child: Container(
        width: 280, margin: const EdgeInsets.only(right: 15),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(height: 160, decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), image: DecorationImage(image: NetworkImage(img), fit: BoxFit.cover)), child: const Center(child: Icon(Icons.play_circle_fill, color: Colors.white, size: 50))),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text('By $author', style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ]),
      ),
    );
  }

  Widget _gridCard(BuildContext context, String title, String time, String img) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10), 
        decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(15)), 
        child: Column(children: [CircleAvatar(radius: 35, backgroundImage: NetworkImage(img)), const SizedBox(height: 10), Text(title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text(time, style: const TextStyle(fontSize: 11, color: Colors.grey))])
      )
    );
  }
}