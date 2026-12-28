import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

const gold = Color(0xFFD4AF37);
double fontSize = 19;
String fontName = 'Normal';
int themeIndex = 0;
bool notif = true;
final themes = [Colors.black, Color(0xFF1A0F00), Color(0xFF0D1B2A), Color(0xFF2A0A12)];
final images = [
  'https://images.unsplash.com/photo-1518895949257-7621c3c786d7?w=800',
  'https://images.unsplash.com/photo-1518199266791-5375a83190b7?w=800',
  'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=800',
  'https://images.unsplash.com/photo-1529156069898-49953e39b3ac?w=800',
  'https://images.unsplash.com/photo-1516589178581-6cd7833ae3b2?w=800',
  'https://images.unsplash.com/photo-1490750967868-88aa4486c946?w=800'
];

class Shayari {
  String cat;
  String text;
  String img;
  Shayari(this.cat, this.text, this.img);
  Map<String, String> toJson() {
    return {'c': cat, 't': text, 'i': img};
  }
  factory Shayari.fromJson(Map<String, dynamic> j) {
    return Shayari(j['c'] ?? 'Love Shayari', j['t'] ?? '', j['i'] ?? images[0]);
  }
}

List<Shayari> base = [
  Shayari('Love Shayari', 'محبت لفظوں کی محتاج نہیں ہوتی،\nیہ تو خاموشی میں بھی محسوس ہوتی ہے۔', images[0]),
  Shayari('Love Shayari', 'تیرے بغیر زندگی ادھوری سی لگتی ہے،\nجیسے کہ رات بغیر چاند کے۔', images[4]),
  Shayari('Sad Shayari', 'کچھ درد ایسے ہوتے ہیں،\nجو صرف خاموشی سمجھتی ہے۔', images[2]),
  Shayari('Attitude Shayari', 'ہم وہی ہیں جو ہم ہیں،\nپسند آئے تو ٹھیک، نہ آئے تو بھی ٹھیک۔', images[1]),
  Shayari('Dosti Shayari', 'دوستی وہ رشتہ ہے،\nجو دل سے نبھایا جاتا ہے۔', images[3])
];
List<Shayari> mine = [];
List<Shayari> favs = [];
List<Shayari> get all {
  return [...mine, ...base];
}

Future<void> loadData() async {
  final p = await SharedPreferences.getInstance();
  fontSize = p.getDouble('fontSize') ?? 19;
  fontName = p.getString('fontName') ?? 'Normal';
  themeIndex = p.getInt('themeIndex') ?? 0;
  notif = p.getBool('notif') ?? true;
  mine = (p.getStringList('mine') ?? []).map((e) => Shayari.fromJson(jsonDecode(e))).toList();
  favs = (p.getStringList('favs') ?? []).map((e) => Shayari.fromJson(jsonDecode(e))).toList();
}

Future<void> saveData() async {
  final p = await SharedPreferences.getInstance();
  await p.setDouble('fontSize', fontSize);
  await p.setString('fontName', fontName);
  await p.setInt('themeIndex', themeIndex);
  await p.setBool('notif', notif);
  await p.setStringList('mine', mine.map((e) => jsonEncode(e.toJson())).toList());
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
  Widget build(BuildContext context) {
    return MaterialApp(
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
}

Widget goldBox(Widget child) {
  return Container(
    decoration: BoxDecoration(
      color: const Color(0xFF111111),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: gold, width: 1.2),
    ),
    child: child,
  );
}

void msg(BuildContext context, String text) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
}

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
      if (mounted) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LanguagePage()));
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(images[0], fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.72)),
          const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('🌙', style: TextStyle(fontSize: 55)),
                Text('👑', style: TextStyle(fontSize: 38)),
                Text('لفظ', style: TextStyle(fontSize: 85, color: gold, fontWeight: FontWeight.bold)),
                Text('L A F Z', style: TextStyle(fontSize: 42, color: gold, letterSpacing: 6, fontWeight: FontWeight.bold)),
                Text('Har Lafz mein\nek Ehsaas...', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontStyle: FontStyle.italic)),
                SizedBox(height: 50),
                SizedBox(width: 200, child: LinearProgressIndicator(color: gold, backgroundColor: Colors.white24)),
                SizedBox(height: 12),
                Text('Loading...'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});
  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  int selected = 0;
  final langs = [
    ['🇵🇰', 'اردو'],
    ['🇮🇳', 'हिंदी'],
    ['Aa', 'Roman Urdu'],
    ['🇬🇧', 'English']
  ];
  @override
  Widget build(BuildContext context) {
    List<Widget> items = [];
    items.add(const Text('🌐 Select Language', style
