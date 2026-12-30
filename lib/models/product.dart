class Product {
  const Product({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.priceNpr,
    required this.description,
    required this.imageUrl,
    required this.fallbackImageAsset,
  });

  final String id;
  final String name;
  final String categoryId;
  final int priceNpr;
  final String description;
  final String imageUrl;
  final String fallbackImageAsset;

  String get formattedPrice =>
      'NPR ${priceNpr.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',')}';
}

class DecorCategory {
  const DecorCategory({required this.id, required this.name});

  final String id;
  final String name;
}
