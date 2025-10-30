/// Product Model
/// 
/// Represents a product in our shopping application
/// This is a simple data class that holds product information
class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });

  /// Sample products for demonstration
  static List<Product> getSampleProducts() {
    return [
      Product(
        id: '1',
        name: 'Wireless Headphones',
        description: 'High-quality wireless headphones with noise cancellation',
        price: 99.99,
        imageUrl: 'https://via.placeholder.com/150/0000FF/FFFFFF?text=Headphones',
      ),
      Product(
        id: '2',
        name: 'Smart Watch',
        description: 'Feature-rich smartwatch with health tracking',
        price: 249.99,
        imageUrl: 'https://via.placeholder.com/150/FF0000/FFFFFF?text=Watch',
      ),
      Product(
        id: '3',
        name: 'Laptop Stand',
        description: 'Ergonomic aluminum laptop stand',
        price: 49.99,
        imageUrl: 'https://via.placeholder.com/150/00FF00/FFFFFF?text=Stand',
      ),
      Product(
        id: '4',
        name: 'USB-C Hub',
        description: '7-in-1 USB-C hub with multiple ports',
        price: 39.99,
        imageUrl: 'https://via.placeholder.com/150/FFFF00/000000?text=Hub',
      ),
      Product(
        id: '5',
        name: 'Mechanical Keyboard',
        description: 'RGB mechanical keyboard with blue switches',
        price: 129.99,
        imageUrl: 'https://via.placeholder.com/150/FF00FF/FFFFFF?text=Keyboard',
      ),
      Product(
        id: '6',
        name: 'Wireless Mouse',
        description: 'Ergonomic wireless mouse with precision tracking',
        price: 29.99,
        imageUrl: 'https://via.placeholder.com/150/00FFFF/000000?text=Mouse',
      ),
    ];
  }
}