import 'package:flutter/foundation.dart';
import '../model/product.dart';
import '../model/cart_item.dart';

/// CartProvider - The Heart of State Management
/// 
/// This class extends ChangeNotifier which is a simple class included in Flutter
/// that provides change notification to its listeners.
/// 
/// KEY CONCEPTS:
/// 1. ChangeNotifier: A class that can be extended or mixed in that provides
///    a change notification API using VoidCallback for notifications.
/// 
/// 2. notifyListeners(): Call this method whenever the data changes and you
///    want to notify all the listening widgets to rebuild.
/// 
/// 3. Consumers/Listeners: Widgets that listen to this provider will automatically
///    rebuild when notifyListeners() is called.
class CartProvider extends ChangeNotifier {
  /// Private list to store cart items
  /// Using Map for O(1) lookup by product ID
  final Map<String, CartItem> _items = {};

  /// Getter to access cart items as a list
  /// Returns an unmodifiable list to prevent external modifications
  List<CartItem> get items => _items.values.toList();

  /// Get the total number of items in cart
  int get itemCount => _items.length;

  /// Get the total quantity of all items
  int get totalQuantity {
    return _items.values.fold(0, (sum, item) => sum + item.quantity);
  }

  /// Calculate the total price of all items in cart
  double get totalAmount {
    return _items.values.fold(
      0.0,
      (sum, item) => sum + item.totalPrice,
    );
  }

  /// Check if cart is empty
  bool get isEmpty => _items.isEmpty;

  /// Check if a product is already in cart
  bool isInCart(String productId) {
    return _items.containsKey(productId);
  }

  /// Get quantity of a specific product in cart
  int getProductQuantity(String productId) {
    return _items[productId]?.quantity ?? 0;
  }

  /// Add a product to the cart
  /// 
  /// If product already exists, increment its quantity
  /// Otherwise, add it as a new cart item
  /// 
  /// IMPORTANT: After modifying the data, we call notifyListeners()
  /// This tells all listening widgets to rebuild with the new data
  void addToCart(Product product) {
    if (_items.containsKey(product.id)) {
      // Product already in cart, increment quantity
      _items[product.id]!.quantity++;
    } else {
      // Add new product to cart
      _items[product.id] = CartItem(product: product, quantity: 1);
    }

    // Notify all listeners that data has changed
    // This triggers a rebuild of all Consumer widgets listening to this provider
    notifyListeners();
  }

  /// Remove a product completely from the cart
  void removeFromCart(String productId) {
    _items.remove(productId);

    // Notify listeners about the change
    notifyListeners();
  }

  /// Increase the quantity of a product in cart
  void increaseQuantity(String productId) {
    if (_items.containsKey(productId)) {
      _items[productId]!.quantity++;

      // Notify listeners to update the UI
      notifyListeners();
    }
  }

  /// Decrease the quantity of a product in cart
  /// If quantity becomes 0, remove the item from cart
  void decreaseQuantity(String productId) {
    if (_items.containsKey(productId)) {
      if (_items[productId]!.quantity > 1) {
        _items[productId]!.quantity--;
      } else {
        // If quantity is 1, remove the item completely
        _items.remove(productId);
      }

      // Notify listeners to update the UI
      notifyListeners();
    }
  }

  /// Update the quantity of a specific product
  void updateQuantity(String productId, int newQuantity) {
    if (_items.containsKey(productId)) {
      if (newQuantity <= 0) {
        // Remove item if quantity is 0 or negative
        _items.remove(productId);
      } else {
        _items[productId]!.quantity = newQuantity;
      }

      // Notify listeners about the change
      notifyListeners();
    }
  }

  /// Clear all items from cart
  void clearCart() {
    _items.clear();

    // Notify listeners that cart is now empty
    notifyListeners();
  }

  /// Get a specific cart item by product ID
  CartItem? getCartItem(String productId) {
    return _items[productId];
  }
}