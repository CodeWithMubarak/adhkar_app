import 'package:flutter/material.dart';
import '../models/dhikr.dart';
import '../widgets/dhikr_card.dart';

class AdhkarDetailScreen extends StatelessWidget {
  final String title;
  final List<Dhikr> adhkarList;

  const AdhkarDetailScreen({
    Key? key,
    required this.title,
    required this.adhkarList,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontFamily: 'Amiri')),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E88E5),
      ),
      backgroundColor: const Color(0xFFF5F5F5),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 12),
        itemCount: adhkarList.length,
        itemBuilder: (ctx, index) {
          return DhikrCard(dhikr: adhkarList[index]);
        },
      ),
    );
  }
}
