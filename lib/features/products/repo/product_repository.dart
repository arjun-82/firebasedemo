import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_demo/features/products/data/product_model.dart';
import 'package:firebase_demo/genaral/exeption/cloud_exception_mapper.dart';
import 'package:firebase_demo/genaral/exeption/failures.dart';
import 'package:firebase_demo/genaral/utils/firebase_collection.dart';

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
        ServerFailure(FirestoreExceptionMapper.mapFirestoreException(e)),
      );
    } catch (e) {
      return left(ServerFailure('Unexpected error: $e'));
    }
  }

  Future<Either<Failure, List<ProductModel>>> getProducts() async {
    try {
      final snapshot = await _firestore
          .collection(FirebaseCollection.products)
          .get();
      final list = snapshot.docs
          .map((doc) => ProductModel.fromMap(doc.data()))
          .toList();
      return right(list);
    } on FirebaseException catch (e) {
      return left(
        ServerFailure(FirestoreExceptionMapper.mapFirestoreException(e)),
      );
    } catch (e) {
      return left(ServerFailure('Unexpected error: $e'));
    }
  }

  // ---------------------------- LazyLoading -----------------------------------------
  Future<Either<Failure, List<ProductModel>>> getPaginated({
    DocumentSnapshot? startAfter,
    int limit = 10,
  }) async {
    try {
      Query query = _firestore
          .collection(FirebaseCollection.products)
          .limit(limit);
      if (startAfter != null) query = query.startAfterDocument(startAfter);

      final snapshot = await query.get();
      final list = snapshot.docs
          .where((doc) => doc.data() != null)
          .map(
            (doc) => ProductModel.fromMap(doc.data()! as Map<String, dynamic>),
          )
          .toList();
      return Right(list);
    } on FirebaseException catch (e) {
      return left(
        ServerFailure(FirestoreExceptionMapper.mapFirestoreException(e)),
      );
    } catch (e) {
      return left(ServerFailure('Unexpected error: $e'));
    }
  }

  Future<Either<Failure, Unit>> update(ProductModel products) async {
    try {
      await _firestore
          .collection(FirebaseCollection.products)
          .doc(products.id)
          .update(products.toMap());
      return right(unit);
    } on FirebaseException catch (e) {
      return left(
        ServerFailure(FirestoreExceptionMapper.mapFirestoreException(e)),
      );
    } catch (e) {
      return left(ServerFailure('Unexpected error: $e'));
    }
  }

  Future<Either<Failure, Unit>> delete(String id) async {
    try {
      await _firestore.collection(FirebaseCollection.products).doc(id).delete();
      return right(unit);
    } on FirebaseException catch (e) {
      return left(
        ServerFailure(FirestoreExceptionMapper.mapFirestoreException(e)),
      );
    } catch (e) {
      return left(ServerFailure('Unexpected error: $e'));
    }
  }
}
