import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

const gold = Color(0xFFD4AF37);
double fontSize = 19;
String fontName = 'Normal';
int themeIndex = 0;
bool dailyNotification = true;
final themes = [Colors.black, const Color(0xFF1A0F00), const Color(0xFF0D1B2A), const Color(0xFF2A0A12)];

class Shayari {
  String category, text, image;
  Shayari(this.category, this.text, this.image);
  Map<String, String> toJson() => {'c': category, 't': text, 'i': image};
  factory Shayari.fromJson(Map<String, dynamic> j) =>
      Shayari(j['c'] ?? 'Love Shayari', j['t'] ?? '', j['i'] ?? images[0]);
}

final images = [
  'https://images.unsplash.com/photo-1518895949257-7621c3c786d7?w=800',
  'https://images.unsplash.com/photo-1518199266791-5375a83190b7?w=800',
  'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=800',
  'https://images.unsplash.com/photo-1529156069898-49953e39b3ac?w=800',
  'https://images.unsplash.com/photo-1516589178581-6cd7833ae3b2?w=800',
  'https://images.unsplash.com/photo-1490750967868-88aa4486c946?w=800',
];

List<Shayari> defaultAll = [
  Shayari('Love Shayari', 'محبت لفظوں کی محتاج نہیں ہوتی،\nیہ تو خاموشی میں بھی محسوس ہوتی ہے۔', images[0]),
  Shayari('Love Shayari', 'تیرے بغیر زندگی ادھوری سی لگتی ہے،\nجیسے کہ رات بغیر چاند کے۔', images[4]),
  Shayari('Sad Shayari', 'کچھ درد ایسے ہوتے ہیں،\nجو صرف خاموشی سمجھتی ہے۔', images[2]),
  Shayari('Attitude Shayari', 'ہم وہی ہیں جو ہم ہیں،\nپسند آئے تو ٹھیک، نہ آئے تو بھی ٹھیک۔', images[1]),
  Shayari('Dosti Shayari', 'دوستی وہ رشتہ ہے،\nجو دل سے نبھایا جاتا ہے۔', images[3]),
];
List<Shayari> userPosts = [];
List<Shayari> favs = [];
List<Shayari> get all => [...userPosts, ...defaultAll];

Future<void> loadData() async {
  final p = await SharedPreferences.getInstance();
  fontSize = p.getDouble('fontSize') ?? 19;
  fontName = p.getString('fontName') ?? 'Normal';
  themeIndex = p.getInt('themeIndex') ?? 0;
  dailyNotification = p.getBool('notification') ?? true;
  userPosts = (p.getStringList('userPosts') ?? [])
      .map((e) => Shayari.fromJson(jsonDecode(e))).toList();
  favs = (p.getStringList('favs') ?? [])
      .map((e) => Shayari.fromJson(jsonDecode(e))).toList();
}

Future<void> saveData() async {
  final p = await SharedPreferences.getInstance();
  await p.setDouble('fontSize', fontSize);
  await p.setString('fontName', fontName);
  await p.setInt('themeIndex', themeIndex);
  await p.setBool('notification', dailyNotification);
  await p.setStringList('userPosts', userPosts.map((e) => jsonEncode(e.toJson())).toList());
  await p.setStringList('favs', favs.map((e) => jsonEncode(e.toJson())).toList());
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadData();
  runApp(const LafzApp());
}

class LafzApp extends StatelessWidget {
  const LafzApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'LAFZ',
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: Colors.black,
          colorScheme: const ColorScheme.dark(primary: gold),
          appBarTheme: const AppBarTheme(backgroundColor: Colors.black, elevation: 0),
        ),
        home: const Splash(),
      );
}

Widget goldBox({required Widget child}) => Container(
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: gold, width: 1.2),
        boxShadow: [BoxShadow(color: gold.withOpacity(.25), blurRadius: 12)],
      ),
      child: child,
    );

class Splash extends StatefulWidget {
  const Splash({super.key});
  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const LanguagePage()));
    });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
        body: Stack(fit: StackFit.expand, children: [
          Image.network(images[0], fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(.72)),
          const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('🌙', style: TextStyle(fontSize: 55)),
            Text('👑', style: TextStyle(fontSize: 38)),
            Text('لفظ', style: TextStyle(fontSize: 85, color: gold, fontWeight: FontWeight.bold)),
            Text('L A F Z', style: TextStyle(fontSize: 42, color: gold, letterSpacing: 6, fontWeight: FontWeight.bold)),
            Text('Har Lafz mein\nek Ehsaas...', textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontStyle: FontStyle.italic)),
            SizedBox(height: 50),
            SizedBox(width: 200, child: LinearProgressIndicator(color: gold, backgroundColor: Colors.white24)),
            SizedBox(height: 12),
            Text('Loading...'),
          ])),
        ]),
      );
}

class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});
  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  int selected = 0;
  final langs = [['🇵🇰', 'اردو'], ['🇮🇳', 'हिंदी'], ['Aa', 'Roman Urdu'], ['🇬🇧', 'English']];
  @override
  Widget build(BuildContext context) => Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('🌐 Select Language',
                style: TextStyle(fontSize: 28, color: gold, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            ...List.generate(langs.length, (i) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: InkWell(
                    onTap: () => setState(() => selected = i),
                    child: goldBox(child: ListTile(
                      leading: Text(langs[i][0], style: const TextStyle(fontSize: 26)),
                      title: Text(langs[i][1], style: const TextStyle(fontSize: 22)),
                      trailing: selected == i ? const Icon(Icons.check_circle, color: gold) : null,
                    )),
                  ),
                )),
            const SizedBox(height: 20),
            SizedBox(
              width: 220, height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: gold, foregroundColor: Colors.black),
                onPressed: () => Navigator.pushReplacement(
                    context, MaterialPageRoute(builder: (_) => const MainShell())),
                child: const Text('OK', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
            ),
          ]),
        ),
      );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;
  void go(int i) => setState(() => index = i);
  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(refresh: () => setState(() {})),
      FavouritePage(refresh: () => setState(() {})),
      UploadPage(onPost: () => go(0)),
      SettingsPage(refresh: () => setState(() {})),
    ];
    return Scaffold(
      backgroundColor: themes[themeIndex],
      body: pages[index],
      floatingActionButton: FloatingActionButton(
        backgroundColor: gold, foregroundColor: Colors.black,
        onPressed: () => go(2),
        child: const Text('🪶', style: TextStyle(fontSize: 24)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: const Color(0xFF111111),
        shape: const CircularNotchedRectangle(),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          navBtn(Icons.home, 'Home', 0),
          navBtn(Icons.favorite, 'Favourite', 1),
          const SizedBox(width: 55),
          navBtn(Icons.cloud_upload, 'Upload', 2),
          navBtn(Icons.settings, 'Settings', 3),
        ]),
      ),
    );
  }
  Widget navBtn(IconData icon, String label, int i) => InkWell(
        onTap: () => go(i),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, color: index == i ? gold : Colors.white70),
            Text(label, style: TextStyle(color: index == i ? gold : Colors.white70, fontSize: 12)),
          ]),
        ),
      );
}

class HomePage extends StatelessWidget {
  final VoidCallback refresh;
  const HomePage({super.key, required this.refresh});
  @override
  Widget build(BuildContext context) {
    final cats = [['❤️', 'Love\nShayari'], ['🌹', 'Sad\nShayari'], ['👑', 'Attitude\nShayari'], ['🤝', 'Dosti\nShayari']];
    final names = ['Love Shayari', 'Sad Shayari', 'Attitude Shayari', 'Dosti Shayari'];
    return SafeArea(child: ListView(padding: const EdgeInsets.all(16), children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        const Icon(Icons.menu, color: gold),
        const Column(children: [
          Text('👑 لفظ', style: TextStyle(fontSize: 34, color: gold, fontWeight: FontWeight.bold)),
          Text('LAFZ', style: TextStyle(letterSpacing: 5, color: gold)),
        ]),
        IconButton(icon: const Icon(Icons.search, color: gold),
            onPressed: () => showSearch(context: context, delegate: ShayariSearch())),
      ]),
      const Center(child: Text('Alfaaz jo dil ko chhoo jaayein... ❤️')),
      const SizedBox(height: 16),
      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: ['اردو', 'हिंदी', 'Roman Urdu', 'English']
              .map((e) => Chip(label: Text(e), backgroundColor: const Color(0xFF222222),
                  side: const BorderSide(color: gold))).toList()),
      const SizedBox(height: 16),
      goldBox(child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(children: [
          Image.network(images[4], height: 190, width: double.infinity, fit: BoxFit.cover),
          Container(height: 190, color: Colors.black.withOpacity(.35)),
          Positioned(right: 16, top: 25, child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            const Text('محبت لفظوں کی\nمحتاج نہیں ہوتی...', textAlign: TextAlign.right, style: TextStyle(fontSize: 24)),
            const SizedBox(height: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: gold, foregroundColor: Colors.black),
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const CategoryPage(category: 'Love Shayari'))),
              child: const Text('Read More'),
            ),
          ])),
        ]),
      )),
      const SizedBox(height: 22),
      const Center(child: Text('✦ Categories ✦',
          style: TextStyle(fontSize: 26, color: gold, fontWeight: FontWeight.bold))),
      const SizedBox(height: 14),
      GridView.builder(
        shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4, crossAxisSpacing: 8, childAspectRatio: .62),
        itemCount: 4,
        itemBuilder: (_, i) => InkWell(
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => CategoryPage(category: names[i]))),
          child: goldBox(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(cats[i][0], style: const TextStyle(fontSize: 34)),
            const SizedBox(height: 8),
            Text(cats[i][1], textAlign: TextAlign.center),
          ])),
        ),
      ),
      const SizedBox(height: 20),
      const Text('🔥 Latest Shayari', style: TextStyle(fontSize: 22, color: gold)),
      ...all.map((s) => ShayariCard(shayari: s, refresh: refresh)),
    ]));
  }
}

class ShayariSearch extends SearchDelegate {
  @override
  List<Widget> buildActions(BuildContext context) =>
      [IconButton(icon: const Icon(Icons.clear), onPressed: () => query = '')];
  @override
  Widget buildLeading(BuildContext context) =>
      IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => close(context, null));
  @override
  Widget buildResults(BuildContext context) => buildSuggestions(context);
  @override
  Widget buildSuggestions(BuildContext context) {
    final list = all.where((s) => s.text.contains(query) || s.category.contains(query)).toList();
    return ListView(children: list.map((s) => ShayariCard(shayari: s)).toList());
  }
}

class CategoryPage extends StatefulWidget {
  final String category;
  const CategoryPage({super.key, required this.category});
  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  int pos = 0;
  @override
  Widget build(BuildContext context) {
    final list = all.where((s) => s.category == widget.category).toList();
    return Scaffold(
      appBar: AppBar(title: Text('${widget.category} ❤️', style: const TextStyle(color: gold))),
      body: list.isEmpty
          ? const Center(child: Text('Yahan abhi shayari nahi hai'))
          : ListView(padding: const EdgeInsets.all(16), children: [
              ShayariCard(shayari: list[pos], refresh: () => setState(() {})),
              const SizedBox(height: 18),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                OutlinedButton(
                    onPressed: pos > 0 ? () => setState(() => pos--) : null,
                    child: const Text('◀ Previous')),
                Text('${pos + 1} / ${list.length}', style: const TextStyle(color: gold, fontSize: 18)),
                OutlinedButton(
                    onPressed: pos < list.length - 1 ? () => setState(() => pos++) : null,
                    child: const Text('Next ▶')),
              ]),
            ]),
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
    final isFav = favs.any((e) => e.text == s.text);
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: goldBox(child: Column(children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: Image.network(s.image, height: 190, width: double.infinity, fit: BoxFit.cover),
        ),
        Padding(
          padding: const EdgeInsets.all(18),
          child: Text(s.text, textAlign: TextAlign.center,
              style: TextStyle(fontSize: fontSize, height: 1.6,
                  fontStyle: fontName == 'Italic' ? FontStyle.italic : FontStyle.normal,
                  fontWeight: fontName == 'Bold' ? FontWeight.bold : FontWeight.normal)),
        ),
        const Text('♥', style: TextStyle(color: gold)),
        Padding(
          padding: const EdgeInsets.all(10),
          child: Wrap(spacing: 8, children: [
            OutlinedButton.icon(icon: const Icon(Icons.copy, size: 16), label: const Text('Copy'),
              onPressed: () {
                Clipboard.setData(ClipboardData(text: s.text));
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Copy Ho Gayi ✅')));
              }),
            OutlinedButton.icon(icon: const Icon(Icons.share, size: 16), label: const Text('Share'),
              onPressed: () {
                Clipboard.setData(ClipboardData(text: '${s.text}\n\n- LAFZ 👑'));
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Share ke liye Copy ✅ WhatsApp par paste karo')));
              }),
            OutlinedButton.icon(
              icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, size: 16, color: Colors.red),
              label: const Text('Favourite'),
              onPressed: () async {
                setState(() => isFav
                    ? favs.removeWhere((e) => e.text == s.text)
                    : favs.add(s));
                await saveData();
                widget.refresh?.call();
              }),
            OutlinedButton.icon(icon: const Icon(Icons.image, size: 16), label: const Text('Status'),
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => StatusMaker(shayari: s)))),
          ]),
        ),
      ])),
    );
  }
}

class FavouritePage extends StatelessWidget {
  final VoidCallback refresh;
  const FavouritePage({super.key, required this.refresh});
  @override
  Widget build(BuildContext context) => SafeArea(child: Column(children: [
        const Padding(padding: EdgeInsets.all(16),
            child: Text('My Favourite ❤️ 👑',
                style: TextStyle(fontSize: 26, color: gold, fontWeight: FontWeight.bold))),
        Expanded(child: favs.isEmpty
            ? const Center(child: Text('Abhi koi favourite nahi hai'))
            : ListView(padding: const EdgeInsets.symmetric(horizontal: 16),
                children: favs.map((s) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: goldBox(child: ListTile(
                        leading: ClipRRect(borderRadius: BorderRadius.circular(10),
                            child: Image.network(s.image, width: 55, height: 55, fit: BoxFit.cover)),
                        title: Text(s.text, maxLines: 2, overflow: TextOverflow.ellipsis),
                        trailing: IconButton(icon: const Icon(Icons.delete, color: gold),
                            onPressed: () async {
                              favs.remove(s);
                              await saveData();
                              refresh();
                            }),
                      )),
                    )).toList())),
        if (favs.isNotEmpty)
          Padding(padding: const EdgeInsets.all(16),
              child: OutlinedButton.icon(icon: const Icon(Icons.delete), label: const Text('Clear All'),
                  onPressed: () async { favs.clear(); await saveData(); refresh(); })),
      ]));
}

class UploadPage extends StatefulWidget {
  final VoidCallback onPost;
  const UploadPage({super.key, required this.onPost});
  @override
  State<UploadPage> createState() => _UploadPageState();
}

class _UploadPageState extends State<UploadPage> {
  final controller = TextEditingController();
  String category = 'Love Shayari';
  int img = 0;
  @override
  Widget build(BuildContext context) => SafeArea(child: ListView(padding: const EdgeInsets.all(18), children: [
        const Text('🪶 Apni Shayari Post Karo',
            style: TextStyle(fontSize: 26, color: gold, fontWeight: FontWeight.bold)),
        const SizedBox(height: 18),
        DropdownButtonFormField<String>(
          value: category, dropdownColor: Colors.black,
          decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
          items: ['Love Shayari', 'Sad Shayari', 'Attitude Shayari', 'Dosti Shayari']
              .map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (v) => setState(() => category = v!),
        ),
        const SizedBox(height: 16),
        TextField(controller: controller, maxLines: 5, style: const Te
