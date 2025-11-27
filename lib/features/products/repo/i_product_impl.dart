import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

// Product Implementation Interface
abstract class IDummyImpl {
  Future<List<Map<String, dynamic>>> fetchProducts();
  Future<void> addProduct(Map<String, dynamic> data);
  Future<void> updateProduct(String id, Map<String, dynamic> data);
  Future<void> deleteProduct(String id);
}

// Product Repository Implementation

@LazySingleton(as: IDummyImpl)
class ProductRepo implements IDummyImpl {
  final List<Map<String, dynamic>> _fakeDb = [];

  @override
  Future<List<Map<String, dynamic>>> fetchProducts() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _fakeDb;
  }

  @override
  Future<void> addProduct(Map<String, dynamic> data) async {
    _fakeDb.add(data);
  }

  @override
  Future<void> updateProduct(String id, Map<String, dynamic> data) async {
    final index = _fakeDb.indexWhere((e) => e['id'] == id);
    if (index != -1) {
      _fakeDb[index] = data;
    }
  }

  @override
  Future<void> deleteProduct(String id) async {
    _fakeDb.removeWhere((e) => e['id'] == id);
  }
}
// Dummy Provider using the IProductImpl

class DummyProvider extends ChangeNotifier {
  final IDummyImpl repo;

  DummyProvider(this.repo);

  List<Map<String, dynamic>> products = [];
  bool isLoading = false;

  Future<void> loadProducts() async {
    isLoading = true;
    notifyListeners();

    products = await repo.fetchProducts();

    isLoading = false;
    notifyListeners();
  }

  Future<void> createProduct(Map<String, dynamic> data) async {
    await repo.addProduct(data);
    await loadProducts();
  }

  Future<void> editProduct(String id, Map<String, dynamic> data) async {
    await repo.updateProduct(id, data);
    await loadProducts();
  }

  Future<void> removeProduct(String id) async {
    await repo.deleteProduct(id);
    await loadProducts();
  }
}