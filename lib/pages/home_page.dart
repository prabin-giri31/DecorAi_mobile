import 'package:material_ui/material_ui.dart';
import 'package:room_vision/data/sample_catalog.dart';
import 'package:room_vision/models/product.dart';
import 'package:room_vision/theme/decorai_theme.dart';
import 'package:room_vision/widgets/decorai_components.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    required this.customerName,
    required this.products,
    required this.searchQuery,
    required this.isWishlisted,
    required this.onSearchChanged,
    required this.onCategorySelected,
    required this.onSeeAll,
    required this.onOpenProfile,
    required this.onNotifications,
    required this.onWishlistTap,
    required this.onProductTap,
    required this.onDesignRoom,
    super.key,
  });

  final String? customerName;
  final List<Product> products;
  final String searchQuery;
  final bool Function(Product product) isWishlisted;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String?> onCategorySelected;
  final VoidCallback onSeeAll;
  final VoidCallback onOpenProfile;
  final VoidCallback onNotifications;
  final ValueChanged<Product> onWishlistTap;
  final ValueChanged<Product> onProductTap;
  final VoidCallback onDesignRoom;

  @override
  Widget build(BuildContext context) {
    final name = customerName?.trim();
    final featured = products.take(4).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 26),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name == null || name.isEmpty
                        ? 'Welcome to DecorAI'
                        : 'Welcome back,',
                    style: DecorAITextStyles.body,
                  ),
                  if (name != null && name.isNotEmpty)
                    Text(name, style: DecorAITextStyles.heading),
                  if (name == null || name.isEmpty)
                    const Text(
                      'Make home feel like you.',
                      style: DecorAITextStyles.heading,
                    ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Notifications',
              onPressed: onNotifications,
              icon: const Icon(Icons.notifications_none_rounded),
              style: IconButton.styleFrom(
                backgroundColor: DecorAIColors.surface,
                foregroundColor: DecorAIColors.darkBrown,
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              tooltip: 'Profile',
              onPressed: onOpenProfile,
              icon: const Icon(Icons.person_outline_rounded),
              style: IconButton.styleFrom(
                backgroundColor: DecorAIColors.beige,
                foregroundColor: DecorAIColors.darkBrown,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        DecorSearchField(value: searchQuery, onChanged: onSearchChanged),
        const SizedBox(height: 20),
        DecorSectionHeading(
          title: 'Shop by category',
          actionLabel: 'See all',
          onAction: onSeeAll,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 104,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: SampleCatalog.categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final category = SampleCatalog.categories[index];
              return DecorCategoryCard(
                category: category,
                icon:
                    SampleCatalog.categoryIcons[category.id] ??
                    Icons.category_outlined,
                onTap: () => onCategorySelected(category.id),
              );
            },
          ),
        ),
        const SizedBox(height: 22),
        _InspirationCard(onTap: onDesignRoom),
        const SizedBox(height: 24),
        DecorSectionHeading(
          title: 'Popular for your home',
          actionLabel: 'View all',
          onAction: onSeeAll,
        ),
        const SizedBox(height: 12),
        if (featured.isEmpty)
          const DecorEmptyState(
            icon: Icons.search_off_rounded,
            title: 'No matching products',
            description: 'Try another product name or category.',
          )
        else
          SizedBox(
            height: 228,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: featured.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) => _productCard(
                featured[index],
                isWishlisted: isWishlisted(featured[index]),
                onWishlistTap: onWishlistTap,
                onTap: onProductTap,
              ),
            ),
          ),
        const SizedBox(height: 22),
      ],
    );
  }
}

class _InspirationCard extends StatelessWidget {
  const _InspirationCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 360;
    return Material(
      color: DecorAIColors.darkBrown,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: compact ? 204 : 150,
          child: Stack(
            fit: StackFit.expand,
            children: [
              DecorNetworkImage(
                url: SampleCatalog.roomImageUrl,
                fallbackImageAsset: SampleCatalog.roomImageFallbackAsset,
                fit: BoxFit.cover,
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                    colors: [Color(0x11000000), Color(0xCC593B25)],
                    stops: [0.12, 1],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(compact ? 14 : 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'ROOM INSPIRATION',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 9),
                    const Text(
                      'Make room for\nbeautiful moments.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        height: 1.15,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Find a look that feels like home.',
                      style: TextStyle(color: Color(0xFFE9EDE8), fontSize: 12),
                    ),
                  ],
                ),
              ),
              const Positioned(
                right: 16,
                bottom: 17,
                child: Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _productCard(
  Product product, {
  required bool isWishlisted,
  required ValueChanged<Product> onWishlistTap,
  required ValueChanged<Product> onTap,
}) {
  return DecorProductCard(
    product: product,
    width: 174,
    isWishlisted: isWishlisted,
    onWishlistTap: () => onWishlistTap(product),
    onTap: () => onTap(product),
  );
}
