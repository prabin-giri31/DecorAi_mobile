import 'package:material_ui/material_ui.dart';
import 'package:room_vision/models/product.dart';

abstract final class SampleCatalog {
  static const roomImageUrl =
      'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0'
      '?auto=format&fit=crop&w=1200&q=80';
  static const roomImageFallbackAsset = 'assets/images/onboarding1.jpg';

  static const categories = <DecorCategory>[
    DecorCategory(id: 'bedsheets', name: 'Bedsheets'),
    DecorCategory(id: 'curtains', name: 'Curtains'),
    DecorCategory(id: 'carpets', name: 'Carpets'),
    DecorCategory(id: 'galaicha', name: 'Galaicha'),
    DecorCategory(id: 'cushion-covers', name: 'Cushion Covers'),
    DecorCategory(id: 'pillow-covers', name: 'Pillow Covers'),
  ];

  static const categoryIcons = <String, IconData>{
    'bedsheets': Icons.bed_outlined,
    'curtains': Icons.curtains_outlined,
    'carpets': Icons.grid_on_outlined,
    'galaicha': Icons.texture_outlined,
    'cushion-covers': Icons.weekend_outlined,
    'pillow-covers': Icons.king_bed_outlined,
  };

  static const products = <Product>[
    Product(
      id: 'soft-cotton-bedsheet',
      name: 'Soft Cotton Bedsheet Set',
      categoryId: 'bedsheets',
      priceNpr: 2450,
      description: 'A breathable cotton bedsheet set in a warm, understated print for everyday comfort.',
      imageUrl: 'https://images.unsplash.com/photo-1616486338812-3dadae4b4ace?auto=format&fit=crop&w=800&q=80',
      fallbackImageAsset: roomImageFallbackAsset,
    ),
    Product(
      id: 'floral-curtain-pair',
      name: 'Floral Print Curtain Pair',
      categoryId: 'curtains',
      priceNpr: 1850,
      description: 'A softly patterned curtain pair that brings a calm, finished feel to your windows.',
      imageUrl: 'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      fallbackImageAsset: roomImageFallbackAsset,
    ),
    Product(
      id: 'woven-living-room-carpet',
      name: 'Woven Living Room Carpet',
      categoryId: 'carpets',
      priceNpr: 4200,
      description: 'A versatile woven carpet with a subtle geometric pattern for a welcoming living room.',
      imageUrl: 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=800&q=80',
      fallbackImageAsset: roomImageFallbackAsset,
    ),
    Product(
      id: 'traditional-galaicha',
      name: 'Traditional Pattern Galaicha',
      categoryId: 'galaicha',
      priceNpr: 5600,
      description: 'A richly patterned galaicha inspired by traditional Nepali home textiles.',
      imageUrl: 'https://images.unsplash.com/photo-1616486029423-aaa4789e8c9a?auto=format&fit=crop&w=800&q=80',
      fallbackImageAsset: roomImageFallbackAsset,
    ),
    Product(
      id: 'embroidered-cushion-cover',
      name: 'Embroidered Cushion Cover',
      categoryId: 'cushion-covers',
      priceNpr: 650,
      description: 'A decorative cushion cover with a delicate embroidered detail and a neutral palette.',
      imageUrl: 'https://images.unsplash.com/photo-1616486338812-3dadae4b4ace?auto=format&fit=crop&w=800&q=80',
      fallbackImageAsset: roomImageFallbackAsset,
    ),
    Product(
      id: 'printed-pillow-cover',
      name: 'Printed Pillow Cover Set',
      categoryId: 'pillow-covers',
      priceNpr: 890,
      description: 'A coordinated pair of soft pillow covers with an easy-to-style botanical print.',
      imageUrl: 'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=800&q=80',
      fallbackImageAsset: roomImageFallbackAsset,
    ),
    Product(
      id: 'everyday-cotton-bedsheet',
      name: 'Everyday Cotton Bedsheet',
      categoryId: 'bedsheets',
      priceNpr: 1950,
      description: 'A comfortable cotton bedsheet with a light, timeless design for a restful bedroom.',
      imageUrl: 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=800&q=80',
      fallbackImageAsset: roomImageFallbackAsset,
    ),
    Product(
      id: 'textured-window-curtains',
      name: 'Textured Window Curtains',
      categoryId: 'curtains',
      priceNpr: 2250,
      description: 'Textured curtains in a versatile natural tone, designed to complement your room.',
      imageUrl: 'https://images.unsplash.com/photo-1616486029423-aaa4789e8c9a?auto=format&fit=crop&w=800&q=80',
      fallbackImageAsset: roomImageFallbackAsset,
    ),
  ];
}
