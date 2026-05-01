import 'package:flutter/material.dart';
import 'product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get total => product.price * quantity;
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _items.fold(0.0, (sum, item) => sum + item.total);

  double get shipping => subtotal > 1500 ? 0 : (subtotal > 0 ? 120 : 0);

  double get total => subtotal + shipping;

  bool get hasFreeShipping => subtotal > 1500;

  void addToCart(Product product) {
    final existing = _items.where((i) => i.product.id == product.id);
    if (existing.isNotEmpty) {
      existing.first.quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void removeFromCart(int productId) {
    _items.removeWhere((i) => i.product.id == productId);
    notifyListeners();
  }

  void incrementQuantity(int productId) {
    final item = _items.firstWhere((i) => i.product.id == productId);
    item.quantity++;
    notifyListeners();
  }

  void decrementQuantity(int productId) {
    final item = _items.firstWhere((i) => i.product.id == productId);
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      removeFromCart(productId);
    }
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
