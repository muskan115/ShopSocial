import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String id;
  final String title;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final String sellerId;
  final String sellerName;
  final List<String> likes;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.sellerId,
    required this.sellerName,
    required this.likes,
  });

  factory Product.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Product(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      imageUrl: data['imageUrl'] ?? '',
      category: data['category'] ?? 'General',
      sellerId: data['sellerId'] ?? '',
      sellerName: data['sellerName'] ?? '',
      likes: List<String>.from(data['likes'] ?? []),
    );
  }
}


class ProductProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<Product> _products = [];

  List<Product> get products => _products;

  Future<void> fetchProducts() async {
    try {
      final snapshot = await _firestore
          .collection('products')
          .orderBy('createdAt', descending: true)
          .get();
      _products =
          snapshot.docs.map((doc) => Product.fromFirestore(doc)).toList();
      notifyListeners();
    } catch (e) {
      print('Error fetching products: $e');
    }
  }

  Future<void> toggleLike(String productId, String userId) async {
    try {
      final docRef = _firestore.collection('products').doc(productId);
      final doc = await docRef.get();
      final likes = List<String>.from(doc['likes'] ?? []);
      if (likes.contains(userId)) {
        likes.remove(userId);
      } else {
        likes.add(userId);
      }
      await docRef.update({'likes': likes});
      await fetchProducts();
    } catch (e) {
      print('Error toggling like: $e');
    }
  }
}
