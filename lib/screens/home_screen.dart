import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../models/product.dart';
import '../services/product_service.dart';
import '../widgets/cart_icon_button.dart';
import '../widgets/category_selector.dart';
import '../widgets/collection_banner.dart';
import '../widgets/product_card.dart';
import '../widgets/search_bar_widget.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> _products = [];

  String _selectedCategory = 'All';
  String _searchQuery = '';

  bool _isLoading = true;
  String? _errorMessage;

  final GlobalKey _collectionKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    try {
      final products = await ProductService.loadProducts();

      if (!mounted) return;

      setState(() {
        _products = products;
        _isLoading = false;
        _errorMessage = null;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _errorMessage = 'Unable to load the collection.';
      });
    }
  }

  List<String> get _categories {
    const preferredOrder = [
      'Dresses',
      'Tops',
      'Trousers',
      'Outerwear',
      'Shoes',
      'Accessories',
    ];

    final availableCategories = _products
        .map((product) => product.category)
        .toSet();

    return [
      'All',
      ...preferredOrder.where(availableCategories.contains),
      ...availableCategories.where(
        (category) => !preferredOrder.contains(category),
      ),
    ];
  }

  List<Product> get _filteredProducts {
    final query = _searchQuery.toLowerCase().trim();

    return _products.where((product) {
      final matchesCategory =
          _selectedCategory == 'All' || product.category == _selectedCategory;

      final matchesSearch = product.name.toLowerCase().contains(query);

      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _showCollection() {
    setState(() {
      _selectedCategory = 'All';
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final collectionContext = _collectionKey.currentContext;

      if (collectionContext != null) {
        Scrollable.ensureVisible(
          collectionContext,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          alignment: 0.05,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final products = _filteredProducts;

    return Scaffold(
      appBar: AppBar(
        title: const Text('VELORA'),
        actions: const [CartIconButton()],
      ),

      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _errorMessage != null
            ? Center(child: Text(_errorMessage!))
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SearchBarWidget(
                      onChanged: (query) {
                        setState(() {
                          _searchQuery = query;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    CollectionBanner(onShopPressed: _showCollection),

                    const SizedBox(height: 24),

                    CategorySelector(
                      categories: _categories,
                      selectedCategory: _selectedCategory,
                      onCategorySelected: (category) {
                        setState(() {
                          _selectedCategory = category;
                        });
                      },
                    ),

                    const SizedBox(height: 24),

                    Row(
                      key: _collectionKey,
                      children: [
                        Expanded(
                          child: Text(
                            _selectedCategory == 'All'
                                ? 'The Collection'
                                : _selectedCategory,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ),
                        Text(
                          '${products.length} items',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    if (products.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(32),
                        child: Center(
                          child: Text(
                            'No products found.',
                            style: TextStyle(color: AppColors.muted),
                          ),
                        ),
                      )
                    else
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: products.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 20,
                              childAspectRatio: 0.62,
                            ),
                        itemBuilder: (context, index) {
                          final product = products[index];

                          return ProductCard(
                            product: product,
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                ProductDetailScreen.routeName,
                                arguments: product,
                              );
                            },
                          );
                        },
                      ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
      ),
    );
  }
}
