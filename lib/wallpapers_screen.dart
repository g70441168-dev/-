import 'package:flutter/material.dart';

class WallpapersScreen extends StatefulWidget {
  const WallpapersScreen({super.key});

  @override
  State<WallpapersScreen> createState() => _WallpapersScreenState();
}

class _WallpapersScreenState extends State<WallpapersScreen> {
  bool _isVipSubscribed = false;
  int _watchedAdsCount = 0;

  final List<Map<String, String>> _wallpapers = [
    {'title': 'آية الكرسي - خط ذهبي', 'url': 'https://unsplash.com'},
    {'title': 'المسجد النبوي الشريف', 'url': 'https://unsplash.com'},
    {'title': 'زخارف إسلامية هادئة', 'url': 'https://unsplash.com'},
    {'title': 'الكعبة المشرفة ليلاً', 'url': 'https://unsplash.com'},
    {'title': 'قباب المسجد الأقصى', 'url': 'https://unsplash.com'},
    {'title': 'مصحف وسبحة - فجر', 'url': 'https://unsplash.com'},
    {'title': 'مئذنة تاريخية', 'url': 'https://unsplash.com'},
    {'title': 'هلال رمضان والنجوم', 'url': 'https://unsplash.com'},
  ];

  void _showVipSubscriptionDialog() {
    showDialog(
      context: context,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          title: const Row(
            children: [
              Icon(Icons.workspace_premium_rounded, color: Color(0xFFD4AF37), size: 28),
              SizedBox(width: 8),
              Text('عضوية المسلم VIP', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0D735F).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('الاشتراك الشهري:', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('150 ج.م / شهر', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF0D735F))),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              const Text('✓ تحميل خلفيات إسلامية إلى ما لا نهاية', style: TextStyle(fontSize: 13)),
              const SizedBox(height: 6),
              const Text('✓ بدون علامة مائية وبأعلى جودة 4K', style: TextStyle(fontSize: 13)),
              const SizedBox(height: 6),
              const Text('✓ إزالة الإعلانات نهائياً من التطبيق', style: TextStyle(fontSize: 13)),
              const SizedBox(height: 6),
              const Text('✓ تحميل مفتوح لجميع سور القرآن بدون نت', style: TextStyle(fontSize: 13)),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('لاحقاً', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0D735F),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                Navigator.pop(context);
                setState(() => _isVipSubscribed = true);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('مبارك! تم تفعيل اشتراك VIP بنجاح، استمتع بتحميل لا نهائي'),
                    backgroundColor: Color(0xFF0D735F),
                  ),
                );
              },
              child: const Text('اشترك الآن (150 ج.م)', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  void _handleCleanDownload(String title) {
    if (_isVipSubscribed) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تم تحميل "$title" فوراً بدون علامة مائية (VIP)'), backgroundColor: const Color(0xFF0D735F)),
      );
      return;
    }
    setState(() => _watchedAdsCount = 0);
    _showAdDialog(title);
  }

  void _showAdDialog(String title) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('تحميل بدون علامة مائية', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('شاهد 3 إعلانات قصيرة لتحميل "$title" بدون علامة مائية، أو اشترك VIP لتحميل لا نهائي.'),
              const SizedBox(height: 14),
              LinearProgressIndicator(value: _watchedAdsCount / 3, color: const Color(0xFF0D735F)),
              const SizedBox(height: 8),
              Text('تمت مشاهدة $_watchedAdsCount من 3 إعلانات', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D735F))),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _showVipSubscriptionDialog();
              },
              child: const Text('اشتراك VIP (150 ج.م)', style: TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0D735F), foregroundColor: Colors.white),
              onPressed: () {
                Navigator.pop(context);
                setState(() => _watchedAdsCount++);
                if (_watchedAdsCount < 3) {
                  _showAdDialog(title);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('تم تحميل "$title" بدون علامة مائية!'), backgroundColor: const Color(0xFF0D735F)),
                  );
                }
              },
              child: Text('مشاهدة إعلان (${_watchedAdsCount + 1}/3)'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (!_isVipSubscribed)
              GestureDetector(
                onTap: _showVipSubscriptionDialog,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF0D735F), Color(0xFF149C82)]),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.workspace_premium_rounded, color: Color(0xFFD4AF37), size: 30),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('اشترك VIP بـ 150 ج.م / شهرياً', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                            Text('تحميل خلفيات لا نهائية بدون علامة مائية وبدون إعلانات', style: TextStyle(color: Colors.white70, fontSize: 11)),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 16),
                    ],
                  ),
                ),
              ),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.62,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: _wallpapers.length,
                itemBuilder: (context, index) {
                  final item = _wallpapers[index];
                  return Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                            child: Image.network(item['url']!, fit: BoxFit.cover),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            children: [
                              Text(item['title']!, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                              const SizedBox(height: 6),
                              if (!_isVipSubscribed)
                                SizedBox(
