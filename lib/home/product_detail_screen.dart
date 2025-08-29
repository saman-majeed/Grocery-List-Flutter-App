import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/firestore_service.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final FirestoreService _firestoreService = FirestoreService();
  final TextEditingController _currentBoughtController = TextEditingController();
  bool _isBought = false;

  @override
  void initState() {
    super.initState();
    _isBought = widget.product.isBought;
    _currentBoughtController.text =
        widget.product.currentBoughtPrice?.toString() ?? '';
  }

  @override
  void dispose() {
    _currentBoughtController.dispose();
    super.dispose();
  }

  Future<void> _onBoughtChanged(bool? value) async {
    if (value == true) {
      final newPrice = double.tryParse(_currentBoughtController.text);
      if (newPrice == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please enter a valid current price")),
        );
        return;
      }

      // Call Firestore service: old current -> last, new -> current
      await _firestoreService.markAsBought(widget.product, newPrice);

      // Update local state
      setState(() {
        widget.product.lastBoughtPrice =
            widget.product.currentBoughtPrice ?? widget.product.lastBoughtPrice;
        widget.product.currentBoughtPrice = newPrice;
        _isBought = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Item marked as bought ✅")),
      );
    } else {
      setState(() {
        _isBought = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(product.imageUrl, height: 150),
            const SizedBox(height: 16),
            Text("Default Price: \$${product.defaultPrice.toStringAsFixed(2)}"),
            const SizedBox(height: 10),
            Text(
              "Last Bought Price: \$${product.lastBoughtPrice?.toStringAsFixed(2) ?? 'N/A'}",
              style: const TextStyle(color: Colors.grey),
            ),
            if (product.currentBoughtPrice != null)
              Text(
                "Current Bought Price: \$${product.currentBoughtPrice?.toStringAsFixed(2) ?? 'N/A'}",
                style: const TextStyle(color: Colors.grey),
              ),
            const SizedBox(height: 16),
            TextField(
              controller: _currentBoughtController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter Current Bought Price",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Checkbox(value: _isBought, onChanged: _onBoughtChanged),
                const Text("Mark as Bought"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
