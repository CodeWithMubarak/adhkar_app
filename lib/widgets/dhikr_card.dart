import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/dhikr.dart';

class DhikrCard extends StatefulWidget {
  final Dhikr dhikr;

  const DhikrCard({super.key, required this.dhikr});

  @override
  State<DhikrCard> createState() => _DhikrCardState();
}

class _DhikrCardState extends State<DhikrCard> {
  int _currentCount = 0;

  @override
  void initState() {
    super.initState();
    _currentCount = widget.dhikr.count;
  }

  void _decrement() {
    if (_currentCount > 0) {
      HapticFeedback.lightImpact();
      setState(() {
        _currentCount--;
      });
    }
  }

  void _reset() {
    setState(() {
      _currentCount = widget.dhikr.count;
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isDone = _currentCount == 0;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: isDone ? Colors.green.withOpacity(0.1) : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Dhikr Reference/Benefit Header
            if (widget.dhikr.reference.isNotEmpty ||
                widget.dhikr.benefit.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(bottom: 8),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.black12)),
                ),
                child: Text(
                  widget.dhikr.reference.isNotEmpty
                      ? widget.dhikr.reference
                      : widget.dhikr.benefit,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            const SizedBox(height: 12),
            // Dhikr Text
            Text(
              widget.dhikr.text,
              style: const TextStyle(
                fontSize: 20,
                fontFamily:
                    'Amiri', // Assuming we might add a font, or use default
                height: 1.5,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 16),
            // Counter and Actions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.refresh, color: Colors.grey),
                  onPressed: _reset,
                ),
                InkWell(
                  onTap: _decrement,
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(
                      color: isDone ? Colors.green : const Color(0xFF1E88E5),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      isDone ? "تم" : "$_currentCount / ${widget.dhikr.count}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.copy, color: Colors.grey),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: widget.dhikr.text));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('تم نسخ الذكر',
                              textDirection: TextDirection.rtl)),
                    );
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
