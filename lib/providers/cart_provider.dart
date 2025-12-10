import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _items = [];

  List<Map<String, dynamic>> get items => _items;

  // ADD TO CART
  void addToCart(Map product) {
    final index = _items.indexWhere((e) => e["name"] == product["name"]);

    if (index != -1) {
      _items[index]["qty"]++;
    } else {
      _items.add({
        "name": product["name"],
        "price": product["price"],
        "image": product["img"],
        "qty": 1,
      });
    }

    notifyListeners();
  }

  // INCREASE QTY
  void increaseQty(Map item) {
    final index = _items.indexWhere((e) => e["name"] == item["name"]);
    if (index != -1) {
      _items[index]["qty"]++;
      notifyListeners();
    }
  }

  // DECREASE QTY
  void decreaseQty(Map item) {
    final index = _items.indexWhere((e) => e["name"] == item["name"]);

    if (index != -1) {
      if (_items[index]["qty"] > 1) {
        _items[index]["qty"]--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  // TOTAL
  int getTotal() {
    int total = 0;
    for (var i in _items) {
      total += (i["price"] as int) * (i["qty"] as int);
    }
    return total;
  }

  // CLEAR
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
