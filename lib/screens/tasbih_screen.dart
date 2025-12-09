import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TasbihScreen extends StatefulWidget {
  const TasbihScreen({super.key});

  @override
  State<TasbihScreen> createState() => _TasbihScreenState();
}

class _TasbihScreenState extends State<TasbihScreen> {
  int _counter = 0;
  int _totalCounter = 0;

  void _increment() {
    HapticFeedback.mediumImpact();
    setState(() {
      _counter++;
      _totalCounter++;
    });
  }

  void _reset() {
    setState(() {
      _counter = 0;
    });
  }

  void _resetTotal() {
    setState(() {
      _totalCounter = 0;
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المسبحة الإلكترونية',
            style: TextStyle(fontFamily: 'Amiri')),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E88E5),
        actions: [
          IconButton(
            onPressed: _resetTotal,
            icon: const Icon(Icons.refresh),
            tooltip: 'تصفير الكل',
          )
        ],
      ),
      backgroundColor: const Color(0xFFF5F5F5),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                      color: Colors.black12, blurRadius: 10, spreadRadius: 2),
                ],
              ),
              child: Column(
                children: [
                  const Text("المجموع الكلي",
                      style: TextStyle(color: Colors.grey)),
                  Text("$_totalCounter",
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 40),
            GestureDetector(
              onTap: _increment,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E88E5),
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [const Color(0xFF42A5F5), const Color(0xFF1565C0)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1565C0).withOpacity(0.5),
                      blurRadius: 15,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    "$_counter",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            TextButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.replay),
              label: const Text("تصفير العداد الحالي"),
            ),
          ],
        ),
      ),
    );
  }
}
