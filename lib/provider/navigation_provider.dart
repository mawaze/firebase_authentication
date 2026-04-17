import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MenuItem {
  String label;
  String link;

  MenuItem({required this.label, required this.link});

  Map<String, dynamic> toJson() => {'label': label, 'link': link};

  factory MenuItem.fromJson(Map<String, dynamic> json) =>
      MenuItem(label: json['label'], link: json['link']);
}

class NavigationProvider extends ChangeNotifier {
  List<String> _breadcrumbs = ["Dashboard"];
  bool isLoading = true;

  List<String> get breadcrumbs => _breadcrumbs;

  Map<String, List<MenuItem>> menuData = {
    "Footer Menu 1": [
      MenuItem(label: "Products", link: "/products"),
      MenuItem(label: "Coupons", link: "/coupons"),
    ],
    "Footer Menu 2": [
      MenuItem(label: "Terms & Conditions", link: "/terms"),
      MenuItem(label: "Privacy Policies", link: "/privacy"),
      MenuItem(label: "About Us", link: "/about"),
      MenuItem(label: "Contact Us", link: "/contact"),
    ],
    "Main Menu": [
      MenuItem(label: "Products", link: "/products"),
      MenuItem(label: "Contact Us", link: "/contact"),
      MenuItem(label: "About Us", link: "/about"),
    ],
  };

  NavigationProvider() {
    _loadFromPrefs();
  }

  void updateBreadcrumb(List<String> items) {
    _breadcrumbs = items;
    notifyListeners();
  }

  Future<void> updateMenuItems(String menuName, List<MenuItem> items) async {
    menuData = Map.from(menuData)..[menuName] = items;
    notifyListeners();
    await _saveToPrefs();
  }

  Future<void> renameMenu(String oldName, String newName, List<MenuItem> items) async {
    final updated = Map<String, List<MenuItem>>.from(menuData);
    updated.remove(oldName);
    updated[newName] = items;
    menuData = updated;
    notifyListeners();
    await _saveToPrefs();
  }

  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final Map<String, dynamic> encoded = {};
    menuData.forEach((key, value) {
      encoded[key] = value.map((item) => item.toJson()).toList();
    });
    await prefs.setString('menu_data', jsonEncode(encoded));
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final String? saved = prefs.getString('menu_data');
    if (saved != null) {
      final Map<String, dynamic> decoded = jsonDecode(saved);
      final Map<String, List<MenuItem>> loaded = {};
      decoded.forEach((key, value) {
        loaded[key] = (value as List)
            .map((item) => MenuItem.fromJson(item as Map<String, dynamic>))
            .toList();
      });
      menuData = loaded;
    }
    isLoading = false;
    notifyListeners();
  }
}