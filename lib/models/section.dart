class Section {
  final String title;
  final String image; // optional, path to asset
  final List<dynamic> items; // Can be List<Dhikr> or other Sections

  const Section({
    required this.title,
    required this.items,
    this.image = '',
  });
}
