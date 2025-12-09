class Dhikr {
  final String text;
  final int count;
  final String reference;
  final String benefit;

  const Dhikr({
    required this.text,
    required this.count,
    this.reference = '',
    this.benefit = '',
  });
}
