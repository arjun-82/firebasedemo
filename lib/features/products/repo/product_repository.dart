import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_demo/features/products/data/product_model.dart';
import 'package:firebase_demo/genaral/exeption/cloud_exception_mapper.dart';
import 'package:firebase_demo/genaral/exeption/failures.dart';
import 'package:firebase_demo/genaral/utils/firebase_collection.dart';

// @lazySingleton
class ProductRepository {
  final _firestore = FirebaseFirestore.instance;
  Future<Either<Failure, ProductModel>> addProduct(
    ProductModel products,
  ) async {
    try {
      final docID = _firestore.collection(FirebaseCollection.products).doc().id;
      final model = products.copyWith(id: docID);
      await _firestore
          .collection(FirebaseCollection.products)
          .doc(docID)
          .set(model.toMap());
      return right(model);
    } on FirebaseException catch (e) {
      return left(
        ServerFailure(FirestoreCloudExceptionMapper.mapFirestoreException(e)),
      );
    } catch (e) {
      return left(ServerFailure('Unexpected error: $e'));
    }
  }

  QueryDocumentSnapshot? lastDoc;
  bool noMoreData = false;

  Future<Either<Failure, List<ProductModel>>> fetchProducts({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    if (noMoreData) return right([]);
    final orderBy = "createAt";
    final limit = 10;
    try {
      Query query = _firestore.collection(FirebaseCollection.products);

      // First add orderBy
      query = query.orderBy(orderBy);

      // Date Filter
      if (startDate != null && endDate != null) {
        query = query
            .where(
              orderBy,
              isGreaterThanOrEqualTo: Timestamp.fromDate(startDate),
            )
            .where(orderBy, isLessThanOrEqualTo: Timestamp.fromDate(endDate));
      }

      // Add pagination after orderBy
      if (lastDoc != null) {
        query = query.startAfterDocument(lastDoc!);
      }

      // Add limit at the end
      query = query.limit(limit);

      final result = await query.get();

      if (result.docs.length >= limit) {
        lastDoc = result.docs.last;
      } else {
        noMoreData = true;
      }

      final products = result.docs
          .map(
            (doc) => ProductModel.fromMap(doc.data() as Map<String, dynamic>),
          )
          .toList();

      return right(products);
    } on FirebaseException catch (e) {
      return left(
        ServerFailure(FirestoreCloudExceptionMapper.mapFirestoreException(e)),
      );
    } catch (e) {
      return left(ServerFailure('Unexpected error: $e'));
    }
  }

  Future<Either<Failure, List<ProductModel>>> fetchProductFilter({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final orderBy = "createAt";
    try {
      Query query = _firestore.collection(FirebaseCollection.products);
      query = query.orderBy(orderBy);
      if (startDate != null && endDate != null) {
        query = query
            .where(
              orderBy,
              isGreaterThanOrEqualTo: Timestamp.fromDate(startDate),
            )
            .where(orderBy, isLessThanOrEqualTo: Timestamp.fromDate(endDate));
      }
      final result = await query.get();
      final products = result.docs
          .map(
            (doc) => ProductModel.fromMap(doc.data() as Map<String, dynamic>),
          )
          .toList();

      return right(products);
    } on FirebaseException catch (e) {
      return left(
        ServerFailure(FirestoreCloudExceptionMapper.mapFirestoreException(e)),
      );
    } catch (e) {
      return left(ServerFailure('Unexpected error: $e'));
    }
  }

  void clearData() {
    lastDoc = null;
    noMoreData = false;
  }

  Future<Either<Failure, ProductModel>> updateProduct(
    ProductModel products,
  ) async {
    try {
      await _firestore
          .collection(FirebaseCollection.products)
          .doc(products.id)
          .update(products.toMap());
      return right(products);
    } on FirebaseException catch (e) {
      return left(
        ServerFailure(FirestoreCloudExceptionMapper.mapFirestoreException(e)),
      );
    } catch (e) {
      return left(ServerFailure('Unexpected error: $e'));
    }
  }

  Future<Either<Failure, num>> fetchTotalProductPrice({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      final collectionRef = _firestore.collection(FirebaseCollection.products);
      final aggregateQuery = collectionRef.aggregate(sum("offerPrice"));
      final result = await aggregateQuery.get();
      final total = result.getSum("offerPrice") ?? 0;
      return right(total);
    } on FirebaseException catch (e) {
      return left(
        ServerFailure(FirestoreCloudExceptionMapper.mapFirestoreException(e)),
      );
    } catch (e) {
      return left(ServerFailure('Unexpected error: $e'));
    }
  }

  Future<Either<Failure, Unit>> deleteProduct(String id) async {
    try {
      await _firestore.collection(FirebaseCollection.products).doc(id).delete();
      return right(unit);
    } on FirebaseException catch (e) {
      return left(
        ServerFailure(FirestoreCloudExceptionMapper.mapFirestoreException(e)),
      );
    } catch (e) {
      return left(ServerFailure('Unexpected error: $e'));
    }
  }
}
