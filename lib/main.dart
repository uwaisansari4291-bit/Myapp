import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const LafzApp());

class LafzApp extends StatelessWidget {
  const LafzApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LAFZ',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        colorScheme: const ColorScheme.dark(primary: Color(0xFFD4AF37)),
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => const LanguageScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Color(0xFF2B1A00)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('🌹', style: TextStyle(fontSize: 70)),
              Text('LAFZ',
                  style: TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD4AF37),
                      letterSpacing: 8)),
              Text('Har Lafz, Ek Ehsaas',
                  style: TextStyle(color: Colors.white70, fontSize: 18)),
              SizedBox(height: 40),
              CircularProgressIndicator(color: Color(0xFFD4AF37)),
              SizedBox(height: 15),
              Text('Loading...', style: TextStyle(color: Colors.white54)),
            ],
          ),
        ),
      ),
    );
  }
}

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final langs = ['اردو  Urdu', 'हिंदी  Hindi', 'Roman Urdu', 'English'];
    return Scaffold(
      appBar: AppBar(title: const Text('Apni Language Chuno')),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: langs.length,
        itemBuilder: (_, i) => Card(
          color: const Color(0xFF1A1A1A),
          child: ListTile(
            title: Text(langs[i], style: const TextStyle(fontSize: 20)),
            trailing: const Icon(Icons.arrow_forward_ios,
                color: Color(0xFFD4AF37)),
            onTap: () => Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (_) => const HomeScreen())),
          ),
        ),
      ),
    );
  }
}

class Shayari {
  final String category, text, image;
  Shayari(this.category, this.text, this.image);
}

final List<Shayari> allShayari = [
  Shayari('Love Shayari',
      'Teri muskurahat se roshan hai meri duniya,\nTu jo mile to har lamha khaas lagta hai.',
      'https://images.unsplash.com/photo-1518895949257-7621c3c786d7?w=800'),
  Shayari('Love Shayari',
      'Mohabbat me nahi hai farq jeene aur marne ka,\nUsi ko dekh kar jeete hain jis kaafir pe dam nikle.',
      'https://images.unsplash.com/photo-1518199266791-5375a83190b7?w=800'),
  Shayari('Sad Shayari',
      'Akela sa lagta hai ab har mehfil me,\nJo apna tha wahi sabse door ho gaya.',
      'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=800'),
  Shayari('Sad Shayari',
      'Aansu bhi ab thak gaye hain beh beh kar,\nDard hai ke kam hone ka naam nahi leta.',
      'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800'),
  Shayari('Attitude Shayari',
      'Hum wahi hain jo hum hain,\nPasand aaye to theek, na aaye to bhi theek.',
      'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=800'),
  Shayari('Dosti Shayari',
      'Dosti me dost, dost ka khuda hota hai,\nMehsoos tab hota hai jab wo juda hota hai.',
      'https://images.unsplash.com/photo-1529156069898-49953e39b3ac?w=800'),
];

final List<Shayari> favourites = [];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;
  final cats = [
    ['Love Shayari', '❤️'],
    ['Sad Shayari', '💔'],
    ['Attitude Shayari', '😎'],
    ['Dosti Shayari', '🤝'],
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      // Home
      Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Assalamualaikum 🌙',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('Aaj kis mood ki shayari chahiye?',
                style: TextStyle(color: Colors.white60)),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12),
                itemCount: cats.length,
                itemBuilder: (_, i) => GestureDetector(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) =>
                              CategoryScreen(category: cats[i][0]))),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A1A),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFD4AF37)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(cats[i][1],
                            style: const TextStyle(fontSize: 45)),
                        const SizedBox(height: 10),
                        Text(cats[i][0],
                            style: const TextStyle(
                                fontSize: 17, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      // Favourite
      favourites.isEmpty
          ? const Center(child: Text('Abhi koi favourite nahi hai ❤️'))
          : ListView(
              children: favourites
                  .map((s) => ShayariCard(shayari: s, refresh: () => setState(() {})))
                  .toList()),
      // Settings
      ListView(
        children: const [
          ListTile(leading: Icon(Icons.notifications), title: Text('Daily Shayari Notification')),
          ListTile(leading: Icon(Icons.share), title: Text('Share App')),
          ListTile(leading: Icon(Icons.star), title: Text('Rate Us')),
          ListTile(leading: Icon(Icons.info), title: Text('LAFZ Version 1.0')),
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('LAFZ 🌹',
            style: TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold)),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search))],
      ),
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: const Color(0xFFD4AF37),
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favourite'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}

class CategoryScreen extends StatelessWidget {
  final String category;
  const CategoryScreen({super.key, required this.category});
  @override
  Widget build(BuildContext context) {
    final list = allShayari.where((s) => s.category == category).toList();
    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (_, i) => ShayariCard(shayari: list[i]),
      ),
    );
  }
}

class ShayariCard extends StatefulWidget {
  final Shayari shayari;
  final VoidCallback? refresh;
  const ShayariCard({super.key, required this.shayari, this.refresh});
  @override
  State<ShayariCard> createState() => _ShayariCardState();
}

class _ShayariCardState extends State<ShayariCard> {
  @override
  Widget build(BuildContext context) {
    final s = widget.shayari;
    final isFav = favourites.contains(s);
    return Card(
      margin: const EdgeInsets.all(14),
      color: const Color(0xFF1A1A1A),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Image.network(s.image, height: 200, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(s.text,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 19, height: 1.5)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon: Icon(isFav ? Icons.favorite : Icons.favorite_border,
                    color: Colors.red),
                onPressed: () {
                  setState(() => isFav ? favourites.remove(s) : favourites.add(s));
                  widget.refresh?.call();
                },
              ),
              IconButton(
                icon: const Icon(Icons.copy),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: s.text));
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Shayari Copy Ho Gayi ✅')));
                },
              ),
              IconButton(
                icon: const Icon(Icons.share),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: '${s.text}\n\n- LAFZ App'));
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Share ke liye Copy Ho Gayi ✅')));
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
