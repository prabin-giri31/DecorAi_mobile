import 'package:material_ui/material_ui.dart';
import 'package:room_vision/models/product.dart';
import 'package:room_vision/theme/decorai_theme.dart';
import 'package:room_vision/widgets/decorai_components.dart';

class ProductDetailsSheet extends StatelessWidget {
  const ProductDetailsSheet({
    required this.product,
    required this.isWishlisted,
    required this.onWishlistTap,
    super.key,
  });

  final Product product;
  final bool isWishlisted;
  final VoidCallback onWishlistTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: DecorNetworkImage(
                url: product.imageUrl,
                fallbackImageAsset: product.fallbackImageAsset,
                fit: BoxFit.cover,
                width: double.infinity,
                height: 220,
              ),
            ),
            const SizedBox(height: 18),
            Text(product.name, style: DecorAITextStyles.heading),
            const SizedBox(height: 8),
            Text(product.formattedPrice, style: DecorAITextStyles.price),
            const SizedBox(height: 12),
            Text(product.description, style: DecorAITextStyles.body),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onWishlistTap,
                icon: Icon(
                  isWishlisted
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                ),
                label: Text(
                  isWishlisted ? 'Remove from wishlist' : 'Add to wishlist',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
