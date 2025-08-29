import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/product_model.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  String? get _uid => _auth.currentUser?.uid;

  // ➕ Add or update product in shopping list
  Future<void> addToShoppingList(Product product) async {
    if (_uid == null) return;

    await _db
        .collection('users')
        .doc(_uid)
        .collection('shopping_list')
        .doc(product.id)
        .set({
      'id': product.id,
      'name': product.name,
      'defaultPrice': product.defaultPrice,
      'imageUrl': product.imageUrl,
      'lastBoughtPrice': product.lastBoughtPrice ?? 0.0,
      'currentBoughtPrice': product.currentBoughtPrice ?? 0.0,
      'isBought': product.isBought,
    }, SetOptions(merge: true));
  }

  // ✅ Mark product as bought, updating price history
  Future<void> markAsBought(Product product, double newCurrentPrice) async {
    if (_uid == null) return;

    final lastPrice = product.currentBoughtPrice ?? product.lastBoughtPrice ?? 0.0;

    await _db
        .collection('users')
        .doc(_uid)
        .collection('shopping_list')
        .doc(product.id)
        .set({
      'id': product.id,
      'name': product.name,
      'defaultPrice': product.defaultPrice,
      'imageUrl': product.imageUrl,
      'lastBoughtPrice': lastPrice,
      'currentBoughtPrice': newCurrentPrice,
      'isBought': true,
    }, SetOptions(merge: true));
  }

  // 📥 Get shopping list stream
  Stream<List<Product>> getShoppingList() {
    if (_uid == null) return const Stream.empty();

    return _db
        .collection('users')
        .doc(_uid)
        .collection('shopping_list')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Product.fromFirestore(doc.data()))
            .toList());
  }

  // ❌ Remove from shopping list
  Future<void> removeFromShoppingList(String productId) async {
    if (_uid == null) return;

    await _db
        .collection('users')
        .doc(_uid)
        .collection('shopping_list')
        .doc(productId)
        .delete();
  }
}
