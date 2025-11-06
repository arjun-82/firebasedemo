import 'package:firebase_demo/genaral/widgets/show_progress.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:firebase_demo/features/product_upload/presentation/view/product_uploadin_screen.dart';
import 'package:firebase_demo/features/products/presentation/provider/product_provider.dart';
import 'package:firebase_demo/features/products/presentation/view/widgets/product_list_tile.dart';
import 'package:firebase_demo/features/products/presentation/view/widgets/confirm_dialog.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<ProductProvider>(
        context,
        listen: false,
      ).fetchAllProductbyOrder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("All Products"), centerTitle: true),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProductUploadinScreen()),
          );
          provider.fetchAllProductbyOrder();
        },
        child: const Icon(Icons.add),
      ),
      body: RefreshIndicator(
        onRefresh: () async => await provider.fetchAllProductbyOrder(),
        child: provider.isloading
            ? const Center(child: CircularProgressIndicator())
            : provider.products.isEmpty
            ? const Center(child: Text('No products available'))
            : ListView.builder(
                itemCount: provider.products.length,
                padding: const EdgeInsets.only(bottom: 80),
                itemBuilder: (context, index) {
                  final product = provider.products[index];
                  return ProductTile(
                    product: product,
                    onEdit: () {},
                    onDelete: () async {
                      await showConfirm(
                        context,
                        bText: "Delete",
                        title: "Delete Product",
                        content:
                            "Are you sure you want to delete this product?",
                        success: () async {
                          showProgrss(context);
                          final navi = Navigator.of(context);
                          await provider.productDelete(product.id.toString());
                          navi.pop();
                        },
                      );
                    },
                  );
                },
              ),
      ),
    );
  }
}
