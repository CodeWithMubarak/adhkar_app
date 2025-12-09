import 'package:flutter/material.dart';
import '../data/adhkar_data.dart';
import 'adhkar_detail_screen.dart';
import 'tasbih_screen.dart';
import 'hisn_muslim_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _navigateTo(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (c) => screen));
  }

  void _showAbout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("عن التطبيق"),
        content: const Text(
            "تطبيق أذكار المسلم\n\nيحتوي على الأذكار اليومية وحصن المسلم.\nنسأل الله القبول."),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("إغلاق"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // List of Menu Items
    final List<Map<String, dynamic>> menuItems = [
      {
        'title': 'أذكار الصباح',
        'icon': Icons.wb_sunny,
        'color': Colors.orangeAccent,
        'screen': const AdhkarDetailScreen(
            title: 'أذكار الصباح', adhkarList: AdhkarData.morningAdhkar),
      },
      {
        'title': 'أذكار المساء',
        'icon': Icons.nights_stay,
        'color': Colors.indigoAccent,
        'screen': const AdhkarDetailScreen(
            title: 'أذكار المساء', adhkarList: AdhkarData.eveningAdhkar),
      },
      {
        'title': 'أذكار النوم',
        'icon': Icons.airline_seat_flat,
        'color': Colors.deepPurpleAccent,
        'screen': const AdhkarDetailScreen(
            title: 'أذكار النوم', adhkarList: AdhkarData.sleepAdhkar),
      },
      {
        'title': 'بعد الصلاة',
        'icon': Icons.mosque,
        'color': Colors.green,
        'screen': const AdhkarDetailScreen(
            title: 'أذكار بعد الصلاة', adhkarList: AdhkarData.postPrayerAdhkar),
      },
      {
        'title': 'أدعية قرآنية',
        'icon': Icons.menu_book,
        'color': Colors.teal,
        'screen': const AdhkarDetailScreen(
            title: 'أدعية قرآنية', adhkarList: AdhkarData.quranicDuas),
      },
      {
        'title': 'حصن المسلم',
        'icon': Icons.shield,
        'color': Colors.brown,
        'screen': const HisnMuslimScreen(),
      },
      {
        'title': 'المسبحة',
        'icon': Icons.fingerprint,
        'color': Colors.blueGrey,
        'screen': const TasbihScreen(),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('أذكار المسلم',
            style: TextStyle(fontFamily: 'Amiri', fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E88E5),
        actions: [
          IconButton(
              onPressed: () => _showAbout(context),
              icon: const Icon(Icons.info_outline)),
        ],
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.1,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: menuItems.length,
          itemBuilder: (context, index) {
            final item = menuItems[index];
            return Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              elevation: 4,
              child: InkWell(
                onTap: () => _navigateTo(context, item['screen']),
                borderRadius: BorderRadius.circular(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor:
                          (item['color'] as Color).withOpacity(0.2),
                      child: Icon(item['icon'] as IconData,
                          size: 30, color: item['color'] as Color),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      item['title'] as String,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Amiri',
                      ),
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
