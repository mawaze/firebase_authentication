import 'package:flutter/material.dart';

class BreadcrumbProvider extends ChangeNotifier {
  List<String> _items = ["Seller"];

  List<String> get items => List.unmodifiable(_items);

  void updateBreadcrumb(List<String> newItems) {
    if (newItems.isEmpty) return;
    _items = List.from(newItems);
    notifyListeners();
  }

  void addItem(String item) {
    _items.add(item);
    notifyListeners();
  }

  void removeLast() {
    if (_items.length > 1) {
      _items.removeLast();
      notifyListeners();
    }
  }

  void reset() {
    _items = ["Seller"];
    notifyListeners();
  }

  void updateItem(int index, String value) {
    if (index < 0 || index >= _items.length) return;
    _items[index] = value;
    notifyListeners();
  }
}