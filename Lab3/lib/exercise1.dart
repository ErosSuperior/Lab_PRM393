import 'dart:async';

/// Exercise 1 – Product Model & Repository
/// Goal: Understand Futures and Streams.

class Product {
  final int id;
  final String name;
  final double price;

  Product({required this.id, required this.name, required this.price});

  @override
  String toString() => 'Product(id: $id, name: $name, price: $price)';
}

class ProductRepository {
  final List<Product> _products = [
    Product(id: 1, name: 'Laptop', price: 999.99),
    Product(id: 2, name: 'Phone', price: 499.99),
  ];

  // Broadcast StreamController to allow multiple listeners
  final StreamController<Product> _controller = StreamController<Product>.broadcast();

  // Future to get all products
  Future<List<Product>> getAll() async {
    await Future.delayed(Duration(milliseconds: 500)); // Simulate delay
    return _products;
  }

  // Stream for real-time updates
  Stream<Product> liveAdded() => _controller.stream;

  // Add a product and emit to stream
  void addProduct(Product product) {
    _products.add(product);
    _controller.add(product);
  }

  void dispose() {
    _controller.close();
  }
}

Future<void> exercise1() async {
  final repository = ProductRepository();

  // Listen to live updates
  repository.liveAdded().listen((product) {
    print('STREAM: New Product Added: $product');
  });

  // Fetch initial list
  print('Fetching all products...');
  final products = await repository.getAll();
  print('Initial Products: $products');

  // Simulate adding a product
  await Future.delayed(Duration(seconds: 1));
  print('Adding a new product...');
  repository.addProduct(Product(id: 3, name: 'Tablet', price: 299.99));

  // Small delay to allow stream event to be processed
  await Future.delayed(Duration(milliseconds: 500));
  repository.dispose();
}
