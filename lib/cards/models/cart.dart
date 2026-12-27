import 'cart_product.dart';

class Cart {
  const Cart({
    required this.id,
    required this.userId,
    required this.products,
    required this.totalProducts,
    required this.totalQuantity,
    required this.total,
    required this.discountedTotal,
  });

  final int id;
  final int userId;
  final List<CartProduct> products;
  final int totalProducts;
  final int totalQuantity;
  final double total;
  final double discountedTotal;

  factory Cart.fromJson(Map<String, dynamic> json) {
    final products = (json['products'] as List).cast<Map<String, dynamic>>();
    return Cart(
      id: json['id'] as int,
      userId: json['userId'] as int,
      products: List.unmodifiable(products.map(CartProduct.fromJson)),
      totalProducts: json['totalProducts'] as int,
      totalQuantity: json['totalQuantity'] as int,
      total: (json['total'] as num).toDouble(),
      discountedTotal: (json['discountedTotal'] as num).toDouble(),
    );
  }
}
