import 'dart:developer';

import 'package:firebase_demo/features/products/data/product_model.dart';
import 'package:firebase_demo/features/products/repo/product_repository.dart';
import 'package:firebase_demo/genaral/widgets/custom_toast.dart';
import 'package:flutter/material.dart';

class ProductProvider extends ChangeNotifier {
  final _repo = ProductRepository();
  DateTime? startDate;
  DateTime? endDate;

  void addData({required DateTime startDate, required DateTime endDate}) {
    this.startDate = startDate;
    this.endDate = endDate;
    notifyListeners();
  }

  //
  bool isLoading = true;
  List<ProductModel> products = [];
  //
  bool isPriceLoading = true;
  num totalPrice = 0;
  //

  Future<void> fetchProducts( ) async {
    isLoading = true;
    notifyListeners();

    final productsDetails = await _repo.fetchProducts(
      startDate: startDate,
      endDate: endDate,
    );
    productsDetails.fold(
      (failure) {
        CustomToast.showError(failure.message);
      },
      (data) {
        log(data.length.toString());
        products.addAll(data);
      },
    );
    isLoading = false;
    notifyListeners();
  }

  // WithOut Lazy

  Future<List<ProductModel>?> fetchProductAll() async {
    log("Fetch all with out Filter");
    final productFilter = await _repo.fetchProductFilter(
      startDate: startDate,
      endDate: endDate,
    );
    return productFilter.fold(
      (failure) {
        CustomToast.showError(failure.message);
        return null;
      },
      (data) {
        return data;
      },
    );
  }

  void clearData() {
    _repo.clearData();
    totalPrice = 0;
    isLoading = true;
    products = [];
    isPriceLoading = true;
    startDate = null;
    endDate = null;
    notifyListeners();
  }

  Future<void> fetchTotalProductPrice() async {
    isPriceLoading = true;
    notifyListeners();
    final total = await _repo.fetchTotalProductPrice();
    total.fold(
      (failure) {
        CustomToast.showError(failure.message);
      },
      (totalSum) {
        totalPrice = totalSum;
        notifyListeners();
      },
    );
    isPriceLoading = false;
    notifyListeners();
  }

  // ADD PRODUCT
  Future<void> addProduct({
    required ProductModel productModel,
    required void Function() success,
    required void Function(String msg) failure,
  }) async {
    final product = await _repo.addProduct(productModel);
    product.fold(
      (fail) {
        failure.call(fail.message);
      },
      (productModel) {
        products.insert(0, productModel);

        notifyListeners();
        success.call();
      },
    );
  }

  // UPDATE PRODUCT
  Future<void> updateProduct(ProductModel productModel) async {
    final result = await _repo.updateProduct(productModel);
    result.fold(
      (failure) {
        CustomToast.showError(failure.message);
      },
      (updated) {
        final index = products.indexWhere((model) => model.id == updated.id);
        if (index == -1) {
          CustomToast.showError("Product Not Found");
        }
        // add update product
        products[index] = updated;
        notifyListeners();
        CustomToast.showSuccess("Product updated successfully");
      },
    );
  }

  // DELETE PRODUCT
  Future<void> deleteProduct(String id) async {
    final deleteProduct = await _repo.deleteProduct(id);
    deleteProduct.fold(
      (failure) {
        CustomToast.showError(failure.message);
      },
      (_) {
        products.removeWhere((p) {
          return p.id == id;
        });
        CustomToast.showSuccess("Product deleted successfully!");
        notifyListeners();
      },
    );
  }
}
