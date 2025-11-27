import 'package:firebase_demo/features/products/data/product_model.dart';
import 'package:flutter/material.dart';

class ProductTile extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const        ProductTile({
    super.key,
    required this.product,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                'https://plus.unsplash.com/premium_photo-1679913792906-13ccc5c84d44?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NXx8cHJvZHVjdHxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&q=60&w=600',
                width: 80,
                height: 80,
                fit: BoxFit.cover,
                errorBuilder: (context, _, __) => Container(
                  width: 80,
                  height: 80,
                  color: Colors.grey[200],
                  child: const Icon(
                    Icons.image_not_supported,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
        
            // Product details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.brand,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
        
                  Text(
                    product.description,
                    style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        '₹${product.offerPrice}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '₹${product.mrp}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
        
            // Action buttons
            Column(
              children: [
                IconButton(
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit, color: Colors.blueAccent),
                  tooltip: 'Edit Product',
                ),
                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  tooltip: 'Delete Product',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


// Future<Either<Failure, List<ProductModel>>> fetchProducts({
  //   DateTime? startDate,
  //   DateTime? endDate,
  // }) async {
  //   final orderBy = "createAt";
  //   final limit = 10;
  //   try {
  //     Query query = _firestore.collection(FirebaseCollection.products);
  //     // Date Filter
  //     if (startDate != null && endDate != null) {
  //       query = query
  //           .where(
  //             orderBy,
  //             isGreaterThanOrEqualTo: Timestamp.fromDate(startDate),
  //           )
  //           .where(orderBy, isLessThanOrEqualTo: Timestamp.fromDate(endDate));
  //     }

  //     if (lastDoc != null) {
  //       query = query.startAfterDocument(lastDoc!);
  //     }
  //     final result = await query.orderBy(orderBy).limit(limit).get();

  //     if (result.docs.length >= limit) {
  //       lastDoc = result.docs.last;
  //     }

  //     final products = result.docs
  //         .map(
  //           (doc) => ProductModel.fromMap(doc.data() as Map<String, dynamic>),
  //         )
  //         .toList();

  //     return right(products);
  //   } on FirebaseException catch (e) {
  //     return left(
  //       ServerFailure(FirestoreCloudExceptionMapper.mapFirestoreException(e)),
  //     );
  //   } catch (e) {
  //     return left(ServerFailure('Unexpected error: $e'));
  //   }
  // }