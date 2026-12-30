import 'package:material_ui/material_ui.dart';
import 'package:room_vision/models/product.dart';
import 'package:room_vision/theme/decorai_theme.dart';

class DecorSectionHeading extends StatelessWidget {
  const DecorSectionHeading({
    required this.title,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: DecorAITextStyles.title)),
        if (actionLabel != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4),
            ),
            child: Text(actionLabel!),
          ),
      ],
    );
  }
}

class DecorSearchField extends StatefulWidget {
  const DecorSearchField({
    required this.onChanged,
    required this.value,
    this.hintText = 'Search products or categories',
    super.key,
  });

  final ValueChanged<String> onChanged;
  final String value;
  final String hintText;

  @override
  State<DecorSearchField> createState() => _DecorSearchFieldState();
}

class _DecorSearchFieldState extends State<DecorSearchField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(DecorSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_controller.text != widget.value) {
      _controller.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      onChanged: widget.onChanged,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: widget.hintText,
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: const Icon(Icons.tune_rounded),
      ),
    );
  }
}

class DecorNetworkImage extends StatelessWidget {
  const DecorNetworkImage({
    required this.url,
    required this.fit,
    this.fallbackImageAsset,
    this.width,
    this.height,
    super.key,
  });

  final String url;
  final BoxFit fit;
  final String? fallbackImageAsset;
  final double? width;
  final double? height;

  Widget _placeholder({required bool loading}) {
    if (!loading && fallbackImageAsset != null) {
      return Image.asset(
        fallbackImageAsset!,
        width: width,
        height: height,
        fit: fit,
      );
    }

    return SizedBox(
      width: width,
      height: height,
      child: ColoredBox(
        color: DecorAIColors.beige,
        child: Center(
          child: loading
              ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: DecorAIColors.brown,
                  ),
                )
              : const Icon(
                  Icons.image_not_supported_outlined,
                  color: DecorAIColors.mutedText,
                  size: 28,
                ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return _placeholder(loading: true);
      },
      errorBuilder: (context, error, stackTrace) =>
          _placeholder(loading: false),
    );
  }
}

class DecorFormField extends StatelessWidget {
  const DecorFormField({
    required this.label,
    required this.controller,
    required this.hint,
    required this.icon,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.suffix,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: DecorAITextStyles.label.copyWith(
            color: DecorAIColors.darkBrown,
            letterSpacing: 0.6,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, size: 20),
            suffixIcon: suffix,
          ),
        ),
      ],
    );
  }
}

class DecorPrimaryButton extends StatelessWidget {
  const DecorPrimaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon ?? Icons.arrow_forward_rounded, size: 18),
        label: Text(label),
      ),
    );
  }
}

class DecorCategoryCard extends StatelessWidget {
  const DecorCategoryCard({
    required this.category,
    required this.icon,
    required this.onTap,
    this.selected = false,
    super.key,
  });

  final DecorCategory category;
  final IconData icon;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final color = selected ? DecorAIColors.brown : DecorAIColors.beige;
    return SizedBox(
      width: 82,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(
                icon,
                color: selected ? Colors.white : DecorAIColors.darkBrown,
                size: 25,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              category.name,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: DecorAITextStyles.label.copyWith(
                color: DecorAIColors.text,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DecorProductCard extends StatelessWidget {
  const DecorProductCard({
    required this.product,
    required this.isWishlisted,
    required this.onWishlistTap,
    required this.onTap,
    this.width = 178,
    super.key,
  });

  final Product product;
  final bool isWishlisted;
  final VoidCallback onWishlistTap;
  final VoidCallback onTap;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Material(
        color: DecorAIColors.surface,
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  DecorNetworkImage(
                    url: product.imageUrl,
                    fallbackImageAsset: product.fallbackImageAsset,
                    fit: BoxFit.cover,
                    height: 132,
                    width: double.infinity,
                  ),
                  Positioned(
                    top: 9,
                    right: 9,
                    child: Material(
                      color: Colors.white.withValues(alpha: 0.94),
                      shape: const CircleBorder(),
                      child: IconButton(
                        tooltip: isWishlisted
                            ? 'Remove from wishlist'
                            : 'Add to wishlist',
                        onPressed: onWishlistTap,
                        constraints: const BoxConstraints.tightFor(
                          width: 36,
                          height: 36,
                        ),
                        padding: EdgeInsets.zero,
                        icon: Icon(
                          isWishlisted
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          size: 19,
                          color: DecorAIColors.brown,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 11, 12, 13),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: DecorAITextStyles.label.copyWith(
                        color: DecorAIColors.text,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      product.formattedPrice,
                      style: DecorAITextStyles.price,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DecorEmptyState extends StatelessWidget {
  const DecorEmptyState({
    required this.icon,
    required this.title,
    required this.description,
    super.key,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: DecorAIColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: DecorAIColors.border),
      ),
      child: Column(
        children: [
          Icon(icon, size: 34, color: DecorAIColors.brown),
          const SizedBox(height: 12),
          Text(
            title,
            style: DecorAITextStyles.title,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: DecorAITextStyles.body,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
