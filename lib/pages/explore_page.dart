import 'package:material_ui/material_ui.dart';
import 'package:room_vision/data/sample_catalog.dart';
import 'package:room_vision/models/product.dart';
import 'package:room_vision/theme/decorai_theme.dart';
import 'package:room_vision/widgets/decorai_components.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({
    required this.products,
    required this.searchQuery,
    required this.selectedCategoryId,
    required this.isWishlisted,
    required this.onSearchChanged,
    required this.onCategorySelected,
    required this.onWishlistTap,
    required this.onProductTap,
    super.key,
  });

  final List<Product> products;
  final String searchQuery;
  final String? selectedCategoryId;
  final bool Function(Product product) isWishlisted;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String?> onCategorySelected;
  final ValueChanged<Product> onWishlistTap;
  final ValueChanged<Product> onProductTap;

  @override
  Widget build(BuildContext context) {
    final productAspectRatio = MediaQuery.sizeOf(context).width < 360
        ? 0.54
        : 0.76;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Text('Explore', style: DecorAITextStyles.heading),
        const SizedBox(height: 6),
        const Text(
          'Find textiles and finishing touches for your home.',
          style: DecorAITextStyles.body,
        ),
        const SizedBox(height: 18),
        DecorSearchField(value: searchQuery, onChanged: onSearchChanged),
        const SizedBox(height: 18),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: const Text('All'),
              selected: selectedCategoryId == null,
              onSelected: (_) => onCategorySelected(null),
            ),
            ...SampleCatalog.categories.map(
              (category) => ChoiceChip(
                label: Text(category.name),
                selected: selectedCategoryId == category.id,
                onSelected: (_) => onCategorySelected(category.id),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          '${products.length} products',
          style: DecorAITextStyles.label.copyWith(color: DecorAIColors.text),
        ),
        const SizedBox(height: 12),
        if (products.isEmpty)
          const DecorEmptyState(
            icon: Icons.search_off_rounded,
            title: 'No products found',
            description: 'Try a different search or category.',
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
      ],
    );
  }
}
