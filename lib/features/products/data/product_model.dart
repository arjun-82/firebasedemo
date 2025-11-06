
import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String? id;
  final String name;
  final String brand;
  final num offerPrice;
  final num mrp;
  final String description;
  final Timestamp? createAt;

  ProductModel({
    this.id,
    required this.name,
    required this.brand,
    required this.offerPrice,
    required this.mrp,
    required this.description,
    this.createAt,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'brand': brand,
      'offerPrice': offerPrice,
      'mrp': mrp,
      'description': description,
      'createAt': createAt ?? FieldValue.serverTimestamp(),
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] != null ? map['id'] as String : null,
      name: map['name'] as String,
      brand: map['brand'] as String,
      offerPrice: map['offerPrice'] as num,
      mrp: map['mrp'] as num,
      description: map['description'] as String,
      createAt: map['createAt'] as Timestamp,
    );
  }

  ProductModel copyWith({
    String? id,
    String? name,
    String? brand,
    num? offerPrice,
    num? mrp,
    String? description,
    Timestamp? createAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      offerPrice: offerPrice ?? this.offerPrice,
      mrp: mrp ?? this.mrp,
      description: description ?? this.description,
      createAt: createAt ?? this.createAt,
    );
  }
}
