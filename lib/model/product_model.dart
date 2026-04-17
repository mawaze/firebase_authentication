class ProductModel {
  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final String category;
  final int sold;
  final String stockStatus; // In Stock / Out Of Stock
  final bool isActive; // status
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
}