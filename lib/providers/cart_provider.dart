// lib/providers/cart_provider.dart

import 'package:flutter/foundation.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  // Use a Map to store the Product object (key) and its Quantity (value)
  final Map<Product, int> _items = {};

  // --- Getters used by CartScreen ---

  // 1. Getter for the Map (used as cartItemsMap in your screen)
  Map<Product, int> get items => _items;

  // 2. Getter for the list of unique products (used as uniqueProducts in your screen)
  List<Product> get products => _items.keys.toList();

  // 3. Getter for the total monetary cost (used as totalCost in your screen)
  double get totalCost {
    double total = 0.0;
    _items.forEach((product, quantity) {
      // Assuming 'product.price' is defined in your Product model
      total += product.price * quantity;
    });
    return total;
  }

  // Calculate the total number of items (not unique products) in the cart
  int get totalItemCount {
    return _items.values.fold(0, (sum, quantity) => sum + quantity);
  }

  // --- Core Methods ---

  /// Adds a product to the cart or increases its quantity.
  void add(Product product) {
    if (_items.containsKey(product)) {
      _items.update(product, (currentQuantity) => currentQuantity + 1);
    } else {
      _items.putIfAbsent(product, () => 1);
    }
    notifyListeners();
  }

  /// Removes one unit of a product from the cart. Removes the product entirely if quantity is 1.
  void remove(Product product) {
    if (!_items.containsKey(product)) return;

    if (_items[product]! == 1) {
      _items.remove(product);
    } else {
      _items.update(product, (currentQuantity) => currentQuantity - 1);
    }

    notifyListeners();
  }

  /// Clears the entire cart.
  void clear() {
    _items.clear();
    notifyListeners();
  }

  // --- Optional: Method to remove an item regardless of quantity ---
  void removeItem(Product product) {
    _items.remove(product);
    notifyListeners();
  }
}
