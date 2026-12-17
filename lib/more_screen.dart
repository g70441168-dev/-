import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:math' as math;
import 'package:http/http.dart' as http;

class MoreScreen extends StatefulWidget {
const MoreScreen({super.key});

@override
State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> with SingleTickerProviderStateMixin {
late TabController _tabController;
int _tasbihCount = 0;

final List<Map<String, String>> _nineBooks = [
{'id': 'bukhari', 'name': 'صحيح البخاري', 'author': 'الإمام محمد بن إسماعيل البخاري'},
{'id': 'muslim', 'name': 'صحيح مسلم', 'author': 'الإمام مسلم بن الحجاج'},
{'id': 'abudawud', 'name': 'سنن أبي داود', 'author': 'الإمام أبو داود السجستاني'},
{'id': 'tirmidhi', 'name': 'جامع الترمذي', 'author': 'الإمام أبو عيسى الترمذي'},
{'id': 'nasai', 'name': 'سنن النسائي', 'author': 'الإمام أحمد بن شعيب النسائي'},
{'id': 'ibnmajah', 'name': 'سنن ابن ماجه', 'author': 'الإمام ابن ماجه القزويني'},
{'id': 'malik', 'name': 'موطأ مالك', 'author': 'الإمام مالك بن أنس'},
{'id': 'ahmad', 'name': 'مسند أحمد', 'author': 'الإمام أحمد بن حنبل'},
{'id': 'darimi', 'name': 'سنن الدارمي', 'author': 'الإمام عبد الله الدارمي'},
 ];

final List<Map<String, String>> _fiqhRules = [
{'title': 'أحكام الطهارة والوضوء', 'details': 'فرائض الوضوء: غسل الوجه، وغسل اليدين إلى المرفقين، ومسح الرأس، وغسل الرجلين إلى الكعبين، والترتيب والموالاة.'},
{'title': 'أحكام الصلاة وشروطها', 'details': 'شروط صحة الصلاة: الإسلام، العقل، التمييز، رفع الحدث، إزالة النجاسة، ستر العورة، دخول الوقت، استقبال القبلة، والنية.'},
{'title': 'أحكام الصيام ومبطلاته', 'details': 'يجب صيام رمضان على كل مسلم بالغ عاقل قادر مقيم، ويثبت برؤية الهلال أو إتمام شعبان ثلاثين يوماً.'},
{'title': 'أحكام الزكاة ونصابها', 'details': 'تجب الزكاة في المال إذا بلغ النصاب (ما يعادل 85 جراماً من الذهب عيار 24) وحال عليه الحول الهجري بمقدار ربع العشر (2.5%).'},
 ];

@override
void initState() {
super.initState();
_tabController = TabController(length: 3, vsync: this);
}

void _openBookHadiths(String bookId, String bookName) {
Navigator.push(
context,
MaterialPageRoute(
builder: (context) => HadithListScreen(bookId: bookId, bookName: bookName),
),
);
}

@override
Widget build(BuildContext context) {
return SafeArea(
child: Column(
children: [
Container(
color: Colors.white,
padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Text('المكتبة الإسلامية والقبلة', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: Color(0xFF0D735F))),
const SizedBox(height: 8),
TabBar(
controller: _tabController,
labelColor: const Color(0xFF0D735F),
unselectedLabelColor: Colors.grey,
indicatorColor: const Color(0xFF0D735F),
tabs: const [
Tab(text: 'الكتب التسعة'),
Tab(text: 'أحكام شرعية'),
Tab(text: 'القبلة والسبحة'),
 ],
),
],
),
),
Expanded(
child: TabBarView(
controller: _tabController,
children: [
ListView.builder(
padding: const EdgeInsets.all(16),
itemCount: _nineBooks.length,
itemBuilder: (context, index) {
final book = _nineBooks[index];
return Container(
margin: const EdgeInsets.only(bottom: 10),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: Colors.grey.shade200),
),
child: ListTile(
onTap: () => _openBookHadiths(book['id']!, book['name']!),
leading: CircleAvatar(
backgroundColor: const Color(0xFF0D735F).withOpacity(0.1),
child: const Icon(Icons.auto_stories_rounded, color: Color(0xFF0D735F)),
),
title: Text(book['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
subtitle: Text(book['author']!, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Color(0xFF0D735F)),
),
);
},
),
ListView.builder(
padding: const EdgeInsets.all(16),
itemCount: _fiqhRules.length,
itemBuilder: (context, index) {
final rule = _fiqhRules[index];
return Container(
margin: const EdgeInsets.only(bottom: 12),
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: const Color(0xFF0D735F).withOpacity(0.2)),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
const Icon(Icons.gavel_rounded, color: Color(0xFFD4AF37), size: 20),
const SizedBox(width: 8),
Text(rule['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF0D735F))),
],
),
const SizedBox(height: 8),
Text(rule['details']!, style: const TextStyle(fontSize: 14, height: 1.6, color: Colors.black87)),
],
),
);
},
),
SingleChildScrollView(
padding: const EdgeInsets.all(20),
child: Column(
children: [
Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
child: Column(
children: [
const Text('اتجاه القبلة (136° جنوب شرق)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
const SizedBox(height: 16),
Transform.rotate(
angle: 136 * (math.pi / 180),
child: const Icon(Icons.navigation_rounded, size: 65, color: Color(0xFF0D735F)),
),
 ],
),
),
const SizedBox(height: 16),
Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
gradient: const LinearGradient(colors: [Color(0xFF0D735F), Color(0xFF149C82)]),
borderRadius: BorderRadius.circular(20),
),
child: Column(
children: [
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
const Text('السبحة الإلكترونية', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
IconButton(
icon: const Icon(Icons.refresh_rounded, color: Colors.white70),
onPressed: () => setState(() => _tasbihCount = 0),
),
 ],
),
Text('$_tasbihCount', style: const TextStyle(color: Colors.white, fontSize: 42, fontWeight: FontWeight.bold)),
const SizedBox(height: 10),
ElevatedButton(
style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: const Color(0xFF0D735F)),
onPressed: () => setState(() => _tasbihCount++),
child: const Text('سبّح الله', style: TextStyle(fontWeight: FontWeight.bold)),
),
],
),
),
],
),
),
],
),
),
],
),
);
}
}

class HadithListScreen extends StatefulWidget {
final String bookId;
final String bookName;
const HadithListScreen({super.key, required this.bookId, required this.bookName});

@override
State<HadithListScreen> createState() => _HadithListScreenState();
}

class _HadithListScreenState extends State<HadithListScreen> {
List<dynamic> _hadiths = [];
bool _loading = true;

@override
void initState() {
super.initState();
_fetchHadiths();
}

Future<void> _fetchHadiths() async {
try {
final res = await http.get(Uri.parse('https://gading.dev{widget.bookId}?range=1-30'));SizedBox(
width: double.infinity,
height: 34,
child: ElevatedButton.icon(
style: ElevatedButton.styleFrom(
backgroundColor: const Color(0xFF0D735F),
foregroundColor: Colors.white,
padding: EdgeInsets.zero,
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
),
onPressed: () => _startAdRewardFlow(item['title']!),
icon: const Icon(Icons.play_arrow_rounded, size: 16, color: Color(0xFFD4AF37)),
label: const Text('بدون علامة (3 إعلانات)', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
),
),
],
),
),
],
),
);
},
),
),
],
),
),
);
}
}
