import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class QuranScreen extends StatefulWidget {
const QuranScreen({super.key});

@override
State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> with SingleTickerProviderStateMixin {
late TabController _tabController;
String _selectedReciter = 'ar.minshawi';
String? _playingSurah;
final Set<int> _downloadedSurahs = {};
List<dynamic> _allSurahs = [];
bool _isLoading = true;

final Map<String, String> _reciters = {
'ar.minshawi': 'مصر: محمد صديق المنشاوي (مرتل)',
'ar.minshawimujawwad': 'مصر: محمد صديق المنشاوي (مجود)',
'ar.husary': 'مصر: محمود خليل الحصري',
'ar.abdulbasitmurattal': 'مصر: عبد الباسط عبد الصمد',
'ar.mustafaismail': 'مصر: مصطفى إسماعيل',
'ar.muhammadrefaat': 'مصر: محمد رفعت',
'ar.mahmoudalialbanna': 'مصر: محمود علي البنا',
'ar.tablawi': 'مصر: محمد محمود الطبلاوي',
'ar.yasseraldossari': 'السعودية: ياسر الدوسري',
'ar.mahermuaiqly': 'السعودية: ماهر المعيقلي',
'ar.abdurrahmaansudais': 'السعودية: عبد الرحمن السديس',
'ar.saoodshuraym': 'السعودية: سعود الشريم',
'ar.saadghamidi': 'السعودية: سعد الغامدي',
'ar.nasseralqatami': 'السعودية: ناصر القطامي',
'ar.alafasy': 'الكويت: مشاري راشد العفاسي',
};

@override
void initState() {
super.initState();
_tabController = TabController(length: 2, vsync: this);
_fetchAll114Surahs();
}

Future<void> _fetchAll114Surahs() async {
try {
final response = await http.get(Uri.parse('https://alquran.cloud'));
if (response.statusCode == 200) {
final data = json.decode(response.body);
setState(() {
_allSurahs = data['data'];
_isLoading = false;
});
}
} catch (e) {
setState(() => _isLoading = false);
}
}

void _openMushaf({int initialPage = 1}) {
Navigator.push(
context,
MaterialPageRoute(
builder: (context) => MadinahMushafScreen(initialPage: initialPage),
),
);
}

@override
Widget build(BuildContext context) {
return SafeArea(
child: Column(
children: [
Container(
padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
color: Colors.white,
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
const Text('مصحف المسلم', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF0D735F))),
ElevatedButton.icon(
style: ElevatedButton.styleFrom(
backgroundColor: const Color(0xFF0D735F),
foregroundColor: Colors.white,
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
),
onPressed: () => _openMushaf(initialPage: 1),
icon: const Icon(Icons.menu_book_rounded, size: 18, color: Color(0xFFD4AF37)),
label: const Text('فتح مصحف المدينة', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
),
 ],
),
const SizedBox(height: 10),
Container(
padding: const EdgeInsets.symmetric(horizontal: 12),
decoration: BoxDecoration(
color: const Color(0xFFF7F9F8),
borderRadius: BorderRadius.circular(14),
border: Border.all(color: const Color(0xFF0D735F).withOpacity(0.3)),
),
child: DropdownButtonHideUnderline(
child: DropdownButton<String>(
value: _selectedReciter,
isExpanded: true,
icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Color(0xFF0D735F)),
items: _reciters.entries.map((entry) {
return DropdownMenuItem(
value: entry.key,
child: Text(entry.value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
);
}).toList(),
onChanged: (val) {
if (val != null) setState(() => _selectedReciter = val);
},
),
),
),
const SizedBox(height: 8),
TabBar(
controller: _tabController,
labelColor: const Color(0xFF0D735F),
unselectedLabelColor: Colors.grey,
indicatorColor: const Color(0xFF0D735F),
tabs: const [
Tab(text: 'السور (114)'),
Tab(text: 'الأجزاء والصفحات (604)'),
 ],
),
],
),
),
Expanded(
child: TabBarView(
controller: _tabController,
children: [
_isLoading
? const Center(child: CircularProgressIndicator(color: Color(0xFF0D735F)))
: ListView.builder(
padding: const EdgeInsets.all(14),
itemCount: _allSurahs.length,
itemBuilder: (context, index) {
final surah = _allSurahs[index];
final int number = surah['number'];
final String name = surah['name'];
final int ayahs = surah['numberOfAyahs'];
final String type = surah['revelationType'] == 'Meccan' ? 'مكية' : 'مدنية';
final isDownloaded = _downloadedSurahs.contains(number);
final isPlaying = _playingSurah == name;

return Container(
margin: const EdgeInsets.only(bottom: 8),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: isPlaying ? const Color(0xFF0D735F) : Colors.grey.shade200),
),
child: ListTile(
onTap: () => _openMushaf(initialPage: number),
leading: CircleAvatar(
backgroundColor: const Color(0xFF0D735F).withOpacity(0.1),
child: Text('type • latex
ayahs آية', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)), trailing: Row( mainAxisSize: MainAxisSize.min, children: [ IconButton( icon: Icon( isDownloaded ? Icons.check_circle_rounded : Icons.download_for_offline_rounded, color: isDownloaded ? const Color(0xFFD4AF37) : Colors.grey.shade600, ), onPressed: () { setState(() =&gt; _downloadedSurahs.add(number)); ScaffoldMessenger.of(context).showSnackBar( SnackBar(content: Text('تم تحميل 

name بصوت ${_reciters[_selectedReciter]} للاستماع بدون نت'), backgroundColor: const Color(0xFF0D735F)),
);
},
),
IconButton(
icon: Icon(
isPlaying ? Icons.pause_circle_filled_rounded : Icons.play_circle_fill_rounded,
color: const Color(0xFF0D735F),
size: 32,
),
onPressed: () {
setState(() => _playingSurah = isPlaying ? null : name);
},
),
],
),
),
);
},
),GridView.builder(
padding: const EdgeInsets.all(16),
gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
crossAxisCount: 3,
childAspectRatio: 1.4,
crossAxisSpacing: 10,
mainAxisSpacing: 10,
),
itemCount: 30,
itemBuilder: (context, index) {
int juz = index + 1;
int startPage = (index * 20) + 1;
return InkWell(
onTap: () => _openMushaf(initialPage: startPage),
child: Container(
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(14),
border: Border.all(color: const Color(0xFF0D735F).withOpacity(0.3)),
),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text('الجزء startPage', style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
 ],
),
),
);
},
),
],
),
),
if (_playingSurah != null)
Container(
padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
color: const Color(0xFF0D735F),
child: Row(
children: [
const Icon(Icons.graphic_eq_rounded, color: Colors.white),
const SizedBox(width: 10),
Expanded(
child: Text(
'تشغيل: {_reciters[_selectedReciter]})',
style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
overflow: TextOverflow.ellipsis,
),
),
IconButton(
icon: const Icon(Icons.close_rounded, color: Colors.white),
onPressed: () => setState(() => _playingSurah = null),
),
],
),
),
],
),
);
}
}

class MadinahMushafScreen extends StatefulWidget {
final int initialPage;
const MadinahMushafScreen({super.key, required this.initialPage});

@override
State<MadinahMushafScreen> createState() => _MadinahMushafScreenState();
}

class _MadinahMushafScreenState extends State<MadinahMushafScreen> {
late PageController _pageController;
int _currentPage = 1;
double _fontSize = 23.0;
bool _isNightMode = false;
final Map<int, String> _cachedPages = {};

@override
void initState() {
super.initState();
_currentPage = widget.initialPage;
_pageController = PageController(initialPage: widget.initialPage - 1);
_loadPage(_currentPage);
}

Future<void> _loadPage(int pageNumber) async {
if (_cachedPages.containsKey(pageNumber)) return;
try {
final res = await http.get(Uri.parse('https://alquran.cloud'));
if (res.statusCode == 200) {
final data = json.decode(res.body);
final List ayahs = data['data']['ayahs'];
String pageText = '';
for (var a in ayahs) {
pageText += '{a['numberInSurah']}﴾ ';
}
setState(() {
_cachedPages[pageNumber] = pageText;
});
}
} catch (e) {}
}

@override
Widget build(BuildContext context) {
final bgColor = _isNightMode ? const Color(0xFF1A1F1E) : const Color(0xFFFBF7EC);
final textColor = _isNightMode ? const Color(0xFFE8ECEB) : const Color(0xFF1E2422);

return Directionality(
textDirection: TextDirection.rtl,
child: Scaffold(
backgroundColor: bgColor,
appBar: AppBar(
backgroundColor: const Color(0xFF0D735F),
foregroundColor: Colors.white,
title: Text('مصحف المدينة • صفحة $`_currentPage / 604', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
actions: [
IconButton(
icon: const Icon(Icons.text_decrease_rounded),
onPressed: () => setState(() => _fontSize = (_fontSize - 2).clamp(16.0, 36.0)),
),
IconButton(
icon: const Icon(Icons.text_increase_rounded),
onPressed: () => setState(() => _fontSize = (_fontSize + 2).clamp(16.0, 36.0)),
),
IconButton(
icon: Icon(_isNightMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
onPressed: () => setState(() => _isNightMode = !_isNightMode),
),
 ],
),
body: PageView.builder(
controller: _pageController,
itemCount: 604,
onPageChanged: (index) {
setState(() => _currentPage = index + 1);
_loadPage(index + 1);
_loadPage(index + 2);
},
itemBuilder: (context, index) {
int pageNum = index + 1;
_loadPage(pageNum);
final text = _cachedPages[pageNum];

return Container(
margin: const EdgeInsets.all(12),
padding: const EdgeInsets.all(18),
decoration: BoxDecoration(
color: bgColor,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.5), width: 2),
),
child: text == null
? const Center(child: CircularProgressIndicator(color: Color(0xFF0D735F)))
: SingleChildScrollView(
child: Column(
children: [
Text(
text,
textAlign: TextAlign.justify,
style: TextStyle(
fontSize: _fontSize,
height: 2.0,
color: textColor,
fontWeight: FontWeight.w500,
),
),
const SizedBox(height: 20),
Container(
padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
decoration: BoxDecoration(
color: const Color(0xFF0D735F).withOpacity(0.1),
borderRadius: BorderRadius.circular(12),
),
child: Text('صفحة `$pageNum', style: const TextStyle(color: Color(0xFF0D735F), fontWeight: FontWeight.bold)),
),
 ],
),
),
);
},
),
),
);
}
}
