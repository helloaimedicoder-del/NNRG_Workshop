import 'product.dart';

/// CartItem Model
/// 
/// Represents an item in the shopping cart
/// Contains the product and its quantity
class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });

  /// Calculate total price for this cart item
  double get totalPrice => product.price * quantity;

  /// Create a copy of the cart item with updated quantity
  CartItem copyWith({int? quantity}) {
    return CartItem(
      product: product,
      quantity: quantity ?? this.quantity,
    );
  }
}