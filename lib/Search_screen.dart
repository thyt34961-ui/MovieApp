import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'produet_detail.dart';
import 'product_model.dart';
import 'product_service.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ProductService _productService = ProductService();

  late Future<List<ProductModel>> _futureProducts;
  List<ProductModel> _allProducts = [];
  String _query = '';

  @override
  void initState() {
    super.initState();
    _futureProducts = _loadProducts();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController
      ..removeListener(_onSearchChanged)
      ..dispose();
    super.dispose();
  }

  Future<List<ProductModel>> _loadProducts() async {
    final products = await _productService.readApi();
    _allProducts = products;
    return products;
  }

  void _onSearchChanged() {
    setState(() {
      _query = _searchController.text.trim().toLowerCase();
    });
  }

  void _retry() {
    setState(() {
      _futureProducts = _loadProducts();
    });
  }

  List<ProductModel> _filterProducts(List<ProductModel> products) {
    if (_query.isEmpty) {
      return products;
    }

    return products.where((product) {
      final title = product.title.toLowerCase();
      final category = product.category.name.toLowerCase();
      final description = product.description.toLowerCase();
      final price = product.price.toString();

      return title.contains(_query) ||
          category.contains(_query) ||
          description.contains(_query) ||
          price.contains(_query);
    }).toList();
  }

  void _openDetail(ProductModel item) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ProductDetailScreen(item)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: TextField(
          controller: _searchController,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: 'Search products',
            border: InputBorder.none,
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    onPressed: () {
                      _searchController.clear();
                    },
                    icon: const Icon(Icons.clear),
                  ),
          ),
        ),
      ),
      body: FutureBuilder<List<ProductModel>>(
        future: _futureProducts,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return _buildErrorState(snapshot.error.toString());
          }

          final products = snapshot.data ?? _allProducts;
          final results = _filterProducts(products);

          if (results.isEmpty) {
            return _buildEmptyState();
          }

          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: results.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = results[index];
              final imageUrl = item.images.isNotEmpty ? item.images.first : '';

              return Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      width: 64,
                      height: 64,
                      child: imageUrl.isEmpty
                          ? Container(color: Colors.grey.shade300)
                          : CachedNetworkImage(
                              imageUrl: imageUrl,
                              fit: BoxFit.cover,
                              placeholder: (_, __) =>
                                  Container(color: Colors.grey.shade300),
                              errorWidget: (_, __, ___) =>
                                  Container(color: Colors.grey.shade400),
                            ),
                    ),
                  ),
                  title: Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    '${item.category.name}\nUSD ${item.price.toStringAsFixed(2)}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  isThreeLine: true,
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => _openDetail(item),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Failed to load products.\n$error',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _retry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    final hasQuery = _query.isNotEmpty;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              hasQuery ? Icons.search_off : Icons.inventory_2_outlined,
              size: 64,
              color: Colors.grey,
            ),
            const SizedBox(height: 12),
            Text(
              hasQuery ? 'No products matched "$_query".' : 'No products found.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
