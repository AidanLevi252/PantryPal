import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../models/pantry_item.dart';

class PantryProvider extends ChangeNotifier {
  final Box<PantryItem> _box = Hive.box<PantryItem>('pantryBox');

  String _searchQuery = "";
  String _selectedCategory = "All";

  List<PantryItem> get _allItems => _box.values.toList();

  List<PantryItem> get items {
    return _allItems.where((item) {
      final matchesSearch = item.name.toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );

      final matchesCategory =
          _selectedCategory == "All" || item.category == _selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  int get totalItems => _allItems.length;

  int get expiringSoonCount {
    final now = DateTime.now();
    return _allItems.where((item) {
      final diff = item.expirationDate.difference(now).inDays;
      return diff >= 0 && diff <= 7;
    }).length;
  }

  List<String> get categories {
    final set = _allItems.map((e) => e.category).toSet().toList();
    return ["All", ...set];
  }

  String get selectedCategory => _selectedCategory;

  void setSearch(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void addItem(PantryItem item) {
    _box.put(item.id, item);
    notifyListeners();
  }

  void deleteItem(String id) {
    _box.delete(id);
    notifyListeners();
  }
}
