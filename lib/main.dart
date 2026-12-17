import 'package:flutter/material.dart';
import 'quran_screen.dart';
import 'wallpapers_screen.dart';
import 'more_screen.dart';

void main() {
runApp(const AlMuslimApp());
}

class AlMuslimApp extends StatelessWidget {
const AlMuslimApp({super.key});

@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'المسلم',
debugShowCheckedModeBanner: false,
theme: ThemeData(
primaryColor: const Color(0xFF0D735F),
scaffoldBackgroundColor: const Color(0xFFF7F9F8),
colorScheme: ColorScheme.fromSeed(
seedColor: const Color(0xFF0D735F),
primary: const Color(0xFF0D735F),
secondary: const Color(0xFFD4AF37),
),
useMaterial3: true,
),
home: const Directionality(
textDirection: TextDirection.rtl,
child: MainNavigationScreen(),
),
);
}
}

class MainNavigationScreen extends StatefulWidget {
const MainNavigationScreen({super.key});

@override
State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
int _selectedIndex = 0;

final List<Widget> _pages = [
const HomeScreen(),
const QuranScreen(),
const WallpapersScreen(),
const MoreScreen(),
 ];

@override
Widget build(BuildContext context) {
return Scaffold(
body: _pages[_selectedIndex],
bottomNavigationBar: BottomNavigationBar(
currentIndex: _selectedIndex,
onTap: (index) => setState(() => _selectedIndex = index),
type: BottomNavigationBarType.fixed,
backgroundColor: Colors.white,
selectedItemColor: const Color(0xFF0D735F),
unselectedItemColor: Colors.grey.shade500,
selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
items: const [
BottomNavigationBarItem(icon: Icon(Icons.mosque_rounded), label: 'الرئيسية'),
BottomNavigationBarItem(icon: Icon(Icons.menu_book_rounded), label: 'المصحف'),
BottomNavigationBarItem(icon: Icon(Icons.wallpaper_rounded), label: 'الخلفيات'),
BottomNavigationBarItem(icon: Icon(Icons.auto_stories_rounded), label: 'المكتبة والقبلة'),
 ],
),
);
}
}

class HomeScreen extends StatelessWidget {
const HomeScreen({super.key});

@override
Widget build(BuildContext context) {
return SafeArea(
child: SingleChildScrollView(
padding: const EdgeInsets.all(20),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text('السلام عليكم', style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
const Text('تطبيق المسلم', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF0D735F))),
 ],
),
Container(
padding: const EdgeInsets.all(10),
decoration: BoxDecoration(
color: const Color(0xFF0D735F).withOpacity(0.1),
borderRadius: BorderRadius.circular(14),
),
child: const Icon(Icons.notifications_none_rounded, color: Color(0xFF0D735F)),
),
],
),
const SizedBox(height: 20),
Container(
width: double.infinity,
padding: const EdgeInsets.all(24),
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFF0D735F), Color(0xFF149C82)],
begin: Alignment.topRight,
end: Alignment.bottomLeft,
),
borderRadius: BorderRadius.circular(24),
),
child: const Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text('الصلاة القادمة • مصر', style: TextStyle(color: Colors.white70, fontSize: 13)),
SizedBox(height: 10),
Text('صلاة العشاء', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
SizedBox(height: 5),
Text('متبقي 00:45:12', style: TextStyle(color: Colors.white70, fontSize: 15)),
 ],
),
),
const SizedBox(height: 25),
const Text('مواقيت الصلاة اليوم', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
const SizedBox(height: 12),
Container(
padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(20),
border: Border.all(color: Colors.grey.shade200),
),
child: Row(
mainAxisAlignment: MainAxisAlignment.spaceAround,
children: [
_buildPrayerTimeItem('الفجر', '05:12', false),
_buildPrayerTimeItem('الظهر', '11:55', false),
_buildPrayerTimeItem('العصر', '02:45', false),
_buildPrayerTimeItem('المغرب', '05:05', false),
_buildPrayerTimeItem('العشاء', '06:28', true),
 ],
),
),
const SizedBox(height: 25),
Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(20),
border: Border.all(color: Colors.grey.shade200),
),
child: const Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text('آية اليوم', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFFD4AF37))),
SizedBox(height: 10),
Text('﴿ أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ ﴾', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0D735F))),
SizedBox(height: 6),
Text('سورة الرعد - آية 28', style: TextStyle(color: Colors.grey, fontSize: 12)),
 ],
),
),
],
),
),
);
}

Widget _buildPrayerTimeItem(String name, String time, bool isNext) {
return Container(
padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
decoration: BoxDecoration(
color: isNext ? const Color(0xFF0D735F).withOpacity(0.1) : Colors.transparent,
borderRadius: BorderRadius.circular(14),
),
child: Column(
children: [
Text(name, style: TextStyle(fontSize: 13, fontWeight: isNext ? FontWeight.bold : FontWeight.normal, color: isNext ? const Color(0xFF0D735F) : Colors.black87)),
const SizedBox(height: 6),
Text(time, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: isNext ? const Color(0xFF0D735F) : Colors.grey.shade700)),
 ],
),
);
}
}
