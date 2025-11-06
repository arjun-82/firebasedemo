import 'package:firebase_demo/features/products/data/product_model.dart';
import 'package:firebase_demo/features/products/repo/product_repository.dart';
import 'package:firebase_demo/genaral/widgets/custom_toast.dart';
import 'package:flutter/material.dart';

class ProductProvider extends ChangeNotifier {
  bool isloading = false;

  List<ProductModel> products = [];
  final _repo = ProductRepository();

  Future<void> addProduct(ProductModel newProduct) async {
    final product = await _repo.addProduct(newProduct);
    product.fold(
      (failure) {
        PopToast.showError(failure.message);
      },
      (productModel) {
        products.add(productModel);
        PopToast.showSuccess("Product added successfully!");
        notifyListeners();
      },
    );
  }

  Future<void> fetchAllProductbyOrder() async {
    _setLoading(true);
    final productsDetails = await _repo.getProducts();
    productsDetails.fold(
      (failure) {
        PopToast.showError(failure.message);
      },
      (data) {
        products = data;
        notifyListeners();
      },
    );
    _setLoading(false);
  }


  Future<void> updateProduct()async{

  }

  Future<void> productDelete(String id) async {
    final deleteProduct = await _repo.delete(id);
    deleteProduct.fold(
      (failure) {
        PopToast.showError(failure.message);
      },
      (_) {
        products.removeWhere((p) {
          return p.id == id;
        });
        PopToast.showSuccess("Product deleted successfully!");
        notifyListeners();
      },
    );
  }

  void _setLoading(bool value) {
    isloading = value;
    notifyListeners();
  }
}
