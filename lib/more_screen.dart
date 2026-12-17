import 'package:flutter/material.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'المكتبة الإسلامية والقبلة',
            style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D735F), fontSize: 19),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          bottom: const TabBar(
            labelColor: Color(0xFF0D735F),
            unselectedLabelColor: Colors.grey,
            indicatorColor: Color(0xFF0D735F),
            labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            tabs: [
              Tab(icon: Icon(Icons.menu_book_rounded), text: 'الكتب التسعة'),
              Tab(icon: Icon(Icons.balance_rounded), text: 'الأحكام'),
              Tab(icon: Icon(Icons.explore_rounded), text: 'القبلة'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            NineBooksTab(),
            AhkamTab(),
            QiblaTab(),
          ],
        ),
      ),
    );
  }
}

class NineBooksTab extends StatelessWidget {
  const NineBooksTab({super.key});

  final List<Map<String, String>> _books = const [
    {'title': 'صحيح البخاري', 'author': 'الإمام محمد بن إسماعيل البخاري', 'count': '7563 حديث'},
    {'title': 'صحيح مسلم', 'author': 'الإمام مسلم بن الحجاج النيسابوري', 'count': '3033 حديث'},
    {'title': 'سنن أبي داود', 'author': 'الإمام سليمان بن الأشعث السجستاني', 'count': '5274 حديث'},
    {'title': 'جامع الترمذي', 'author': 'الإمام محمد بن عيسى الترمذي', 'count': '3956 حديث'},
    {'title': 'سنن النسائي', 'author': 'الإمام أحمد بن شعيب النسائي', 'count': '5758 حديث'},
    {'title': 'سنن ابن ماجه', 'author': 'الإمام محمد بن يزيد ابن ماجه', 'count': '4341 حديث'},
    {'title': 'موطأ مالك', 'author': 'الإمام مالك بن أنس', 'count': '1857 حديث'},
    {'title': 'مسند أحمد', 'author': 'الإمام أحمد بن حنبل', 'count': '27647 حديث'},
    {'title': 'سنن الدارمي', 'author': 'الإمام عبد الله بن عبد الرحمن الدارمي', 'count': '3503 حديث'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _books.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final book = _books[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF0D735F).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.auto_stories_rounded, color: Color(0xFF0D735F)),
            ),
            title: Text(book['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            subtitle: Text('${book['author']} • ${book['count']}', style: const TextStyle(fontSize: 12)),
            trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Color(0xFF0D735F)),
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => Directionality(
                  textDirection: TextDirection.rtl,
                  child: AlertDialog(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                    title: Text(book['title']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D735F))),
                    content: const Text(
                      'عن أمير المؤمنين أبي حفص عمر بن الخطاب رضي الله عنه قال: سمعت رسول الله ﷺ يقول:\n\n«إنما الأعمال بالنيات، وإنما لكل امرئ ما نوى...»',
                      style: TextStyle(height: 1.7, fontSize: 15),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('إغلاق', style: TextStyle(color: Color(0xFF0D735F), fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class AhkamTab extends StatelessWidget {
  const AhkamTab({super.key});

  final List<Map<String, String>> _ahkam = const [
    {
      'title': 'أحكام الطهارة والوضوء',
      'summary': 'فرائض الوضوء، سننه، ونواقضه، وأحكام التيمم والمسح على الخفين.',
      'details': 'فرائض الوضوء ستة: غسل الوجه، وغسل اليدين إلى المرفقين، ومسح الرأس، وغسل الرجلين إلى الكعبين، والترتيب، والموالاة.'
    },
    {
      'title': 'أحكام الصلاة ومبطلاتها',
      'summary': 'شروط صحة الصلاة، أركانها، واجباتها، وسجود السهو.',
      'details': 'أركان الصلاة أربعة عشر ركناً، منها القيام مع القدرة، وتكبيرة الإحرام، وقراءة الفاتحة، والركوع، والسجود.'
    },
    {
      'title': 'أحكام الصيام والزكاة',
      'summary': 'مفطرات الصيام، الأعذار المبيحة للفطر، ونصاب زكاة المال والذهب.',
      'details': 'تجب زكاة المال إذا بلغ النصاب (ما يعادل 85 جراماً من الذهب عيار 24) وحال عليه الحول الهجري بمقدار ربع العشر (2.5%).'
    },
    {
      'title': 'أحكام المعاملات والبيوع',
      'summary': 'الضوابط الشرعية للبيع والشراء، وتحريم الربا والغش والاحتكار.',
      'details': 'الأصل في المعاملات الحل والإباحة ما لم تشتمل على ربا أو غرر فاحش أو ظلم وأكل لأموال الناس بالباطل.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _ahkam.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = _ahkam[index];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.check_circle_rounded, color: Color(0xFFD4AF37), size: 22),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF0D735F))),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(item['summary']!, style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
              const Divider(height: 20),
              Text(item['details']!, style: const TextStyle(fontSize: 14, height: 1.6)),
            ],
          ),
        );
      },
    );
  }
}

class QiblaTab extends StatelessWidget {
  const QiblaTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('اتجاه القبلة المشرفة', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0D735F))),
            const SizedBox(height: 8),
            Text('مكة المكرمة • زاوية 136° جنوب شرق', style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
            const SizedBox(height: 30),
            Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(color: const Color(0xFFD4AF37), width: 4),
                boxShadow: [
                  BoxShadow(color: const Color(0xFF0D735F).withOpacity(0.15), blurRadius: 20, spreadRadius: 4),
                ],
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.navigation_rounded, size: 75, color: Color(0xFF0D735F)),
                  SizedBox(height: 10),
                  Text('الكعبة المشرفة', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D735F), fontSize: 15)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF0D735F).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'ضع الهاتف بشكل أفقي بعيداً عن المعادن لتحديد الاتجاه بدقة',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Color(0xFF0D735F), fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
