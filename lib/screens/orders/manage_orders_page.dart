import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ── Model ─────────────────────────────────────────────────────────────────────

class ProductModel {
  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final String category;
  final int sold;
  final String stockStatus; // e.g. "In Stock", "Out Of Stock"
  final bool isActive;
  final bool isOnSale;

  const ProductModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.category,
    required this.sold,
    required this.stockStatus,
    required this.isActive,
    required this.isOnSale,
  });

  ProductModel copyWith({
    String? id,
    String? name,
    String? imageUrl,
    double? price,
    String? category,
    int? sold,
    String? stockStatus,
    bool? isActive,
    bool? isOnSale,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      category: category ?? this.category,
      sold: sold ?? this.sold,
      stockStatus: stockStatus ?? this.stockStatus,
      isActive: isActive ?? this.isActive,
      isOnSale: isOnSale ?? this.isOnSale,
    );
  }
}

// ── ViewModel ─────────────────────────────────────────────────────────────────

class ProductOrderViewModel extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  List<ProductModel> _allProducts = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;

  List<ProductModel> get filteredProducts {
    if (_searchQuery.trim().isEmpty) return List.unmodifiable(_allProducts);
    final q = _searchQuery.toLowerCase();
    return _allProducts.where((p) {
      return p.id.toLowerCase().contains(q) ||
          p.name.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
    }).toList();
  }

  Future<void> loadProducts() async {
    _setLoading(true);
    _clearError();
    try {
      await Future.delayed(const Duration(milliseconds: 400));

      // Dummy Data
      _allProducts = [
        const ProductModel(
          id: 'P001',
          name: 'Wireless Headphones',
          imageUrl: '',
          price: 4500,
          category: 'Electronics',
          sold: 23,
          stockStatus: 'In Stock',
          isActive: true,
          isOnSale: false,
        ),
        const ProductModel(
          id: 'P002',
          name: 'Men T-Shirt',
          imageUrl: '',
          price: 1200,
          category: 'Fashion',
          sold: 15,
          stockStatus: 'Out Of Stock',
          isActive: false,
          isOnSale: true,
        ),
      ];
    } catch (_) {
      _errorMessage = 'Failed to load products. Please try again.';
    } finally {
      _setLoading(false);
    }
  }

  void onSearchChanged(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> deleteProduct(String productId) async {
    _allProducts.removeWhere((p) => p.id == productId);
    notifyListeners();
  }

  void toggleStatus(String productId) {
    final i = _allProducts.indexWhere((p) => p.id == productId);
    if (i == -1) return;
    _allProducts[i] =
        _allProducts[i].copyWith(isActive: !_allProducts[i].isActive);
    notifyListeners();
  }

  void toggleOnSale(String productId) {
    final i = _allProducts.indexWhere((p) => p.id == productId);
    if (i == -1) return;
    _allProducts[i] =
        _allProducts[i].copyWith(isOnSale: !_allProducts[i].isOnSale);
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

// ── Page Entry Point ──────────────────────────────────────────────────────────

class ProductOrderPage extends StatelessWidget {
  const ProductOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProductOrderViewModel()..loadProducts(),
      child: const _ProductOrderView(),
    );
  }
}

// ── View ──────────────────────────────────────────────────────────────────────

class _ProductOrderView extends StatelessWidget {
  const _ProductOrderView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Page Header
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, size: 20),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Product Order Page',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Padding(
                    padding: EdgeInsets.only(left: 28),
                    child: Text(
                      'Manage the data and availability of your products in your inventory.',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ── Search Row
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: const [
                  SizedBox(width: 10),
                  _SearchField(),
                ],
              ),
            ),

            const SizedBox(height: 2),

            // ── Table
            Expanded(
              child: Container(
                color: Colors.white,
                child: Column(
                  children: const [
                    _TableHeader(),
                    Divider(height: 1, color: Color(0xFFE0E0E0)),
                    Expanded(child: _TableBody()),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Search Field ──────────────────────────────────────────────────────────────

class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductOrderViewModel>(
      builder: (context, vm, _) => SizedBox(
        width: 250,
        height: 36,
        child: TextField(
          onChanged: vm.onSearchChanged,
          style: const TextStyle(fontSize: 12),
          decoration: InputDecoration(
            hintText: 'Search by category, id, title...',
            hintStyle: TextStyle(fontSize: 11, color: Colors.grey.shade400),
            suffixIcon: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.search, size: 14, color: Colors.white),
              label: const Text(
                'Search',
                style: TextStyle(fontSize: 11, color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1A73E8),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(6),
                    bottomRight: Radius.circular(6),
                  ),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                elevation: 0,
              ),
            ),
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: Color(0xFF1A73E8)),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Table Header ──────────────────────────────────────────────────────────────

class _TableHeader extends StatelessWidget {
  const _TableHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEAF3FB),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Row(
        children: const [
          _HeaderCell('#', flex: 1),
          _HeaderCell('PRODUCT', flex: 4),
          _HeaderCell('PRICE (RS)', flex: 2),
          _HeaderCell('CATEGORY', flex: 3),
          _HeaderCell('SOLD', flex: 2),
          _HeaderCell('STATUS', flex: 2),
          _HeaderCell('ON SALE', flex: 2),
          _HeaderCell('ACTION', flex: 2),
        ],
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  final String label;
  final int flex;
  const _HeaderCell(this.label, {required this.flex});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1A73E8),
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

// ── Table Body ────────────────────────────────────────────────────────────────

class _TableBody extends StatelessWidget {
  const _TableBody();

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductOrderViewModel>(
      builder: (context, vm, _) {
        if (vm.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (vm.errorMessage != null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.error_outline, color: Colors.red.shade300, size: 40),
                const SizedBox(height: 10),
                Text(
                  vm.errorMessage!,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
                const SizedBox(height: 12),
                TextButton(onPressed: vm.loadProducts, child: const Text('Retry')),
              ],
            ),
          );
        }

        final products = vm.filteredProducts;

        if (products.isEmpty) {
          return Center(
            child: Text(
              'No product found!',
              style: TextStyle(
                color: Colors.red.shade400,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }

        return ListView.separated(
          itemCount: products.length,
          separatorBuilder: (_, __) =>
          const Divider(height: 1, color: Color(0xFFF0F0F0)),
          itemBuilder: (context, index) => _TableRow(
            product: products[index],
            index: index + 1,
          ),
        );
      },
    );
  }
}

// ── Table Row ─────────────────────────────────────────────────────────────────

class _TableRow extends StatelessWidget {
  final ProductModel product;
  final int index;

  const _TableRow({
    required this.product,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final vm = context.read<ProductOrderViewModel>();

    return Container(
      color: index.isEven ? const Color(0xFFFAFAFA) : Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(
              '$index',
              style: const TextStyle(fontSize: 12, color: Colors.black87),
            ),
          ),

          // Product
          Expanded(
            flex: 4,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: product.imageUrl.isNotEmpty
                      ? Image.network(
                    product.imageUrl,
                    width: 36,
                    height: 36,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _imgPlaceholder(),
                  )
                      : _imgPlaceholder(),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        product.stockStatus,
                        style: TextStyle(
                          fontSize: 10,
                          color: product.stockStatus == 'In Stock'
                              ? Colors.green.shade600
                              : Colors.red.shade400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            flex: 2,
            child: Text(
              product.price.toStringAsFixed(0),
              style: const TextStyle(fontSize: 12, color: Colors.black87),
            ),
          ),

          Expanded(
            flex: 3,
            child: Text(
              product.category.isNotEmpty ? product.category : '–',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          Expanded(
            flex: 2,
            child: Text(
              '${product.sold}',
              style: const TextStyle(fontSize: 12, color: Colors.black87),
            ),
          ),

          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: () => vm.toggleStatus(product.id),
              child: _Toggle(isOn: product.isActive),
            ),
          ),

          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: () => vm.toggleOnSale(product.id),
              child: _Toggle(isOn: product.isOnSale),
            ),
          ),

          Expanded(
            flex: 2,
            child: Row(
              children: [
                InkWell(
                  onTap: () {
                    // TODO: Navigate to Edit Product Page
                  },
                  borderRadius: BorderRadius.circular(4),
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(
                      Icons.edit_outlined,
                      size: 18,
                      color: Color(0xFF1A73E8),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                InkWell(
                  onTap: () => _confirmDelete(context, vm),
                  borderRadius: BorderRadius.circular(4),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Icon(
                      Icons.delete_outline,
                      size: 18,
                      color: Colors.red.shade400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _imgPlaceholder() => Container(
    width: 36,
    height: 36,
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.circular(4),
    ),
    child: Icon(
      Icons.image_outlined,
      size: 18,
      color: Colors.grey.shade400,
    ),
  );

  void _confirmDelete(BuildContext context, ProductOrderViewModel vm) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Product'),
        content: Text('Are you sure you want to delete "${product.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              vm.deleteProduct(product.id);
            },
            child: Text(
              'Delete',
              style: TextStyle(color: Colors.red.shade400),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Toggle Switch ─────────────────────────────────────────────────────────────

class _Toggle extends StatelessWidget {
  final bool isOn;
  const _Toggle({required this.isOn});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 40,
      height: 22,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: isOn
            ? const Color(0xFF4CAF50).withOpacity(0.3)
            : Colors.grey.shade300,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedAlign(
            duration: const Duration(milliseconds: 200),
            alignment: isOn ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: 18,
              height: 18,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isOn
                    ? const Color(0xFF4CAF50)
                    : Colors.grey.shade400,
              ),
              child: isOn
                  ? const Icon(Icons.check, size: 11, color: Colors.white)
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}