import 'cart.dart';

class CartsResponse {
  const CartsResponse({
    required this.carts,
    required this.total,
    required this.skip,
    required this.limit,
  });

  final List<Cart> carts;
  final int total;
  final int skip;
  final int limit;

  factory CartsResponse.fromJson(Map<String, dynamic> json) {
    final carts = (json['carts'] as List).cast<Map<String, dynamic>>();
    return CartsResponse(
      carts: List.unmodifiable(carts.map(Cart.fromJson)),
      total: json['total'] as int,
      skip: json['skip'] as int,
      limit: json['limit'] as int,
    );
  }
}
