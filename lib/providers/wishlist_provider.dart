import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class WishlistItem {
  final String id;
  final String title;
  final String imageUrl;
  final double price;
  final String category;

  WishlistItem({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.price,
    required this.category,
  });
}

class WishlistProvider extends ChangeNotifier {
  final List<WishlistItem> _items = [];

  List<WishlistItem> get items => _items;
  int get itemCount => _items.length;

  bool isWishlisted(String productId) {
    return _items.any((item) => item.id == productId);
  }

  void toggleWishlist(WishlistItem item) {
    if (isWishlisted(item.id)) {
      _items.removeWhere((i) => i.id == item.id);
    } else {
      _items.add(item);
    }
    notifyListeners();
  }

  void removeItem(String productId) {
    _items.removeWhere((i) => i.id == productId);
    notifyListeners();
  }

  void clearWishlist() {
    _items.clear();
    notifyListeners();
  }
}
