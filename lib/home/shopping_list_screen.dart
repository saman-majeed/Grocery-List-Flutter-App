import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/firestore_service.dart';
import 'product_detail_screen.dart';

class ShoppingListScreen extends StatelessWidget {
  const ShoppingListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final FirestoreService firestoreService = FirestoreService();

    return Scaffold(
      appBar: AppBar(title: const Text("My Shopping List")),
      body: StreamBuilder<List<Product>>(
        stream: firestoreService.getShoppingList(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final products = snapshot.data!;
          if (products.isEmpty) {
            return const Center(child: Text("No items in your list"));
          }

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];

              return ListTile(
                leading: Image.network(product.imageUrl, width: 50),
                title: Text(
                  product.name,
                  style: TextStyle(
                    decoration: product.isBought
                        ? TextDecoration.lineThrough
                        : null,
                    color: product.isBought ? Colors.grey : null,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        "Default: \$${product.defaultPrice.toStringAsFixed(2)} | Last: \$${product.lastBoughtPrice?.toStringAsFixed(2) ?? 'N/A'}"),
                    if (product.currentBoughtPrice != null)
                      Text(
                          "Current: \$${product.currentBoughtPrice?.toStringAsFixed(2) ?? 'N/A'}"),
                  ],
                ),
                trailing: Checkbox(
                  value: product.isBought,
                  onChanged: (value) async {
                    final newValue = value ?? false;

                    if (newValue) {
                      // Automatically move old current price to lastBoughtPrice
                      final newCurrentPrice =
                          product.currentBoughtPrice ?? product.defaultPrice;

                      await firestoreService.markAsBought(
                        product,
                        newCurrentPrice,
                      );
                    }
                  },
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => ProductDetailScreen(product: product)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
