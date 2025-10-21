class Food {
  final String id;
  final String name;
  final String imageAssets;
  final String description;
  final double price;

  Food({
    required this.id,
    required this.name,
    required this.imageAssets,
    required this.description,
    required this.price,
  });

  String get _name => name;
  double get _price => price;
}
