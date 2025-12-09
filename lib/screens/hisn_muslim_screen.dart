import 'package:flutter/material.dart';
import '../data/adhkar_data.dart';
import '../models/dhikr.dart';
import 'adhkar_detail_screen.dart';

class HisnMuslimScreen extends StatelessWidget {
  const HisnMuslimScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('حصن المسلم', style: TextStyle(fontFamily: 'Amiri')),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E88E5),
      ),
      backgroundColor: const Color(0xFFF5F5F5),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView.builder(
          itemCount: AdhkarData.hisnMuslimSections.length,
          padding: const EdgeInsets.all(8),
          itemBuilder: (context, index) {
            final section = AdhkarData.hisnMuslimSections[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: ListTile(
                leading: const Icon(Icons.book, color: Color(0xFF1E88E5)),
                title: Text(
                  section.title,
                  style: const TextStyle(
                    fontFamily: 'Amiri',
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  // Ensure we pass List<Dhikr>
                  final List<Dhikr> dhikrs = section.items.cast<Dhikr>();
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (c) => AdhkarDetailScreen(
                        title: section.title,
                        adhkarList: dhikrs,
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
