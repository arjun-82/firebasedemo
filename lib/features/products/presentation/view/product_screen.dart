import 'dart:developer';
import 'package:firebase_demo/features/products/service/pdf_service.dart';
import 'package:firebase_demo/genaral/widgets/easy_navi.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:firebase_demo/features/products/presentation/provider/product_provider.dart';
import 'package:firebase_demo/features/products/presentation/view/product_uploadin_screen.dart';
// import 'package:firebase_demo/features/products/presentation/view/product_update_screen.dart';
import 'package:firebase_demo/features/products/presentation/view/widgets/product_list_tile.dart';
import 'package:firebase_demo/features/products/presentation/view/widgets/confirm_dialog.dart';
import 'package:firebase_demo/genaral/widgets/show_progress.dart';
import 'package:firebase_demo/genaral/widgets/custom_toast.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initData();
      _onScroll();
    });
  }

  @override
  void dispose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.dispose();
  }

  // Extract scroll listener to separate method
  void _onScroll() {
    scrollController.addListener(() {
      final provider = context.read<ProductProvider>();
      if (scrollController.position.pixels != 0 &&
          scrollController.position.atEdge &&
          !provider.isLoading) {
        provider.fetchProducts();
        log("📜 Fetching more...");
      }
    });
  }

  void initData() {
    final provider = context.read<ProductProvider>();
    provider
      ..clearData()
      ..fetchProducts()
      ..fetchTotalProductPrice();
  }

  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);
    final startDate = DateFormat(
      'dd-MM-yyyy',
    ).format(provider.startDate ?? DateTime.now());
    final endDate = DateFormat(
      'dd-MM-yyyy',
    ).format(provider.endDate ?? DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "All Products",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: "Upload",
            onPressed: () {
              EasyNavi.push(
                ProductUploadinScreen(
                  onBack: (back) async {
                    log("Back: $back");
                    if (back == true) {
                      initData();
                    }
                  },
                ),
              );
            },
            child: const Icon(Icons.add),
          ),
          SizedBox(width: 20),
          if (provider.startDate == null && provider.endDate == null)
            FloatingActionButton(
              heroTag: "Date Filter",
              onPressed: () => _pickDateRange(context),
              child: const Icon(Icons.filter_list_rounded),
            ),

          if (provider.startDate != null && provider.endDate != null)
            FloatingActionButton.extended(
              heroTag: " Clear",
              onPressed: () {
                context.read<ProductProvider>().clearData();
                initData();
              },
              icon: const Icon(Icons.clear_rounded),
              label: Text(
                "$startDate → $endDate",
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
          SizedBox(width: 10),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          initData();
        },
        child: (provider.isLoading && provider.products.isEmpty)
            ? const Center(child: CircularProgressIndicator())
            : provider.products.isEmpty
            ? const Center(
                child: Text(
                  'No products available for this date range',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              )
            : ListView.builder(
                controller: scrollController,
                padding: const EdgeInsets.only(bottom: 80),
                itemCount: provider.products.length + 1,
                itemBuilder: (context, index) {
                  if (index == provider.products.length) {
                    // Stop Loading At index is Last
                    return (provider.products.isNotEmpty && provider.isLoading)
                        ? const Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Center(child: CircularProgressIndicator()),
                          )
                        : const SizedBox.shrink();
                  }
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
                          showProgress();
                          await provider.deleteProduct(product.id.toString());
                          EasyNavi.pop();
                          CustomToast.showSuccess("Product deleted!");
                        },
                      );
                    },
                  );
                },
              ),
      ),

      bottomNavigationBar: Container(
        height: 70,
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (provider.startDate != null && provider.endDate != null)
              FloatingActionButton(
                heroTag: "Download Pdf",
                backgroundColor: Colors.blue,
                onPressed: () async {
                  await PdfService().createSamplePdf(productProvider: provider);
                },
                child: const Icon(Icons.picture_as_pdf_outlined),
              ),
            SizedBox(width: 30),
            if (provider.startDate != null && provider.endDate != null)
              FloatingActionButton(
                heroTag: "Download excel",
                backgroundColor: Colors.blue,
                onPressed: () async {
                  await PdfService().createSamplePdf(productProvider: provider);
                },
                child: const Icon(Icons.list),
              ),
          ],
        ),
      ),
    );
  }

  _pickDateRange(BuildContext context) async {
    final now = DateTime.now();
    final provider = context.read<ProductProvider>();
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
    );
    if (picked == null) {
      CustomToast.showError('Please select data...');
    }
    CustomToast.showSuccess(
      'Date in between ${picked!.start} and ${picked.end}',
    );

    provider
      ..clearData()
      ..addData(startDate: picked.start, endDate: picked.end)
      ..fetchProducts();
  }
}
