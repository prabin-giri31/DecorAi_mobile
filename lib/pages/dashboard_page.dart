import 'package:material_ui/material_ui.dart';
import 'package:room_vision/data/sample_catalog.dart';
import 'package:room_vision/models/product.dart';
import 'package:room_vision/pages/design_room_page.dart';
import 'package:room_vision/pages/explore_page.dart';
import 'package:room_vision/pages/home_page.dart';
import 'package:room_vision/pages/login_page.dart';
import 'package:room_vision/pages/profile_page.dart';
import 'package:room_vision/pages/wishlist_page.dart';
import 'package:room_vision/theme/decorai_theme.dart';
import 'package:room_vision/widgets/bottom_navigation.dart';
import 'package:room_vision/widgets/product_details_sheet.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({this.customerName, this.customerEmail, super.key});

  final String? customerName;
  final String? customerEmail;

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  String _searchQuery = '';
  String? _selectedCategoryId;
  final Set<String> _wishlistIds = {};

  List<Product> get _matchingProducts {
    final query = _searchQuery.trim().toLowerCase();
    return SampleCatalog.products.where((product) {
      final category = SampleCatalog.categories.firstWhere(
        (item) => item.id == product.categoryId,
      );
      final matchesCategory =
          _selectedCategoryId == null ||
          product.categoryId == _selectedCategoryId;
      final matchesQuery =
          query.isEmpty ||
          product.name.toLowerCase().contains(query) ||
          category.name.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  bool _isWishlisted(Product product) => _wishlistIds.contains(product.id);

  void _selectCategory(String? categoryId) {
    setState(() {
      _selectedCategoryId = categoryId;
      _selectedIndex = 1;
    });
  }

  void _toggleWishlist(Product product) {
    setState(() {
      if (!_wishlistIds.add(product.id)) {
        _wishlistIds.remove(product.id);
      }
    });
  }

  void _openProduct(Product product) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: DecorAIColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => ProductDetailsSheet(
        product: product,
        isWishlisted: _isWishlisted(product),
        onWishlistTap: () {
          _toggleWishlist(product);
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showNotificationsInfo() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Notifications will appear here when the service is connected.',
        ),
      ),
    );
  }

  void _showVisualizationInfo() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Room visualization needs a connected design service to get started.',
        ),
      ),
    );
  }

  void _signOut() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final wishlist = SampleCatalog.products.where(_isWishlisted).toList();

    return Scaffold(
      backgroundColor: DecorAIColors.surface,
      body: SafeArea(
        bottom: false,
        child: ColoredBox(
          color: DecorAIColors.surface,
          child: IndexedStack(
            index: _selectedIndex,
            children: [
              HomePage(
                customerName: widget.customerName,
                products: _matchingProducts,
                searchQuery: _searchQuery,
                isWishlisted: _isWishlisted,
                onSearchChanged: (value) =>
                    setState(() => _searchQuery = value),
                onCategorySelected: _selectCategory,
                onSeeAll: () {
                  setState(() {
                    _selectedCategoryId = null;
                    _selectedIndex = 1;
                  });
                },
                onOpenProfile: () => setState(() => _selectedIndex = 4),
                onNotifications: _showNotificationsInfo,
                onWishlistTap: _toggleWishlist,
                onProductTap: _openProduct,
                onDesignRoom: () => setState(() => _selectedIndex = 2),
              ),
              ExplorePage(
                products: _matchingProducts,
                searchQuery: _searchQuery,
                selectedCategoryId: _selectedCategoryId,
                isWishlisted: _isWishlisted,
                onSearchChanged: (value) =>
                    setState(() => _searchQuery = value),
                onCategorySelected: (categoryId) =>
                    setState(() => _selectedCategoryId = categoryId),
                onWishlistTap: _toggleWishlist,
                onProductTap: _openProduct,
              ),
              DesignRoomPage(onVisualize: _showVisualizationInfo),
              WishlistPage(
                products: wishlist,
                isWishlisted: _isWishlisted,
                onWishlistTap: _toggleWishlist,
                onProductTap: _openProduct,
                onExplore: () => setState(() => _selectedIndex = 1),
              ),
              ProfilePage(
                customerName: widget.customerName,
                customerEmail: widget.customerEmail,
                onWishlist: () => setState(() => _selectedIndex = 3),
                onNotifications: _showNotificationsInfo,
                onSignOut: _signOut,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigation(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
      ),
    );
  }
}
