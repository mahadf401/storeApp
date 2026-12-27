import 'package:flutter/material.dart';
import 'package:phase_2_architecture/features/cart/domain/models/cart_item.dart';
import 'package:phase_2_architecture/features/store/domain/models/product.dart';

class CartController with ChangeNotifier {
  // Using a Map where the Key is the Product ID. 
  // This makes finding and updating items super fast!
  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => _items;

  // Get total number of unique items in the cart
  int get itemCount => _items.length;

  // Calculate the total checkout price
  double get totalAmount {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.product.price * cartItem.quantity;
    });
    return total;
  }

  // Add a product to the cart or increase its quantity
  void addItem(Product product) {
    if (_items.containsKey(product.id)) {
      // Item exists, increase quantity
      _items.update(
        product.id,
        (existingCartItem) => CartItem(
          product: existingCartItem.product,
          quantity: existingCartItem.quantity + 1,
        ),
      );
    } else {
      // Item is new, add it with quantity 1
      _items.putIfAbsent(
        product.id,
        () => CartItem(product: product),
      );
    }
    notifyListeners();
  }

  // Remove a single item entirely from the cart
  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  // Decrease quantity of an item
  void removeSingleItem(String productId) {
    if (!_items.containsKey(productId)) return;

    if (_items[productId]!.quantity > 1) {
      _items.update(
        productId,
        (existingCartItem) => CartItem(
          product: existingCartItem.product,
          quantity: existingCartItem.quantity - 1,
        ),
      );
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  // Empty the entire cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}