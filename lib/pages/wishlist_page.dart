import 'package:material_ui/material_ui.dart';
import 'package:room_vision/models/product.dart';
import 'package:room_vision/theme/decorai_theme.dart';
import 'package:room_vision/widgets/decorai_components.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({
    required this.products,
    required this.isWishlisted,
    required this.onWishlistTap,
    required this.onProductTap,
    required this.onExplore,
    super.key,
  });

  final List<Product> products;
  final bool Function(Product product) isWishlisted;
  final ValueChanged<Product> onWishlistTap;
  final ValueChanged<Product> onProductTap;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final productAspectRatio = MediaQuery.sizeOf(context).width < 360
        ? 0.54
        : 0.76;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Text('Wishlist', style: DecorAITextStyles.heading),
        const SizedBox(height: 6),
        const Text(
          'Keep the home pieces you love close by.',
          style: DecorAITextStyles.body,
        ),
        const SizedBox(height: 20),
        if (products.isEmpty)
          const DecorEmptyState(
            icon: Icons.favorite_border_rounded,
            title: 'Your wishlist is waiting',
            description:
                'Tap the heart on a product to save it here for later.',
          )
        else
          GridView.builder(
            itemCount: products.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: productAspectRatio,
            ),
            itemBuilder: (context, index) {
              final product = products[index];
              return DecorProductCard(
                product: product,
                width: double.infinity,
                isWishlisted: isWishlisted(product),
                onWishlistTap: () => onWishlistTap(product),
                onTap: () => onProductTap(product),
              );
            },
          ),
        if (products.isEmpty) ...[
          const SizedBox(height: 16),
          DecorPrimaryButton(
            label: 'Explore products',
            icon: Icons.explore_outlined,
            onPressed: onExplore,
          ),
        ],
      ],
    );
  }
}
