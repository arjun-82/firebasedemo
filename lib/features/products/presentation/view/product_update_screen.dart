import 'package:firebase_demo/features/products/presentation/provider/product_provider.dart';
import 'package:firebase_demo/genaral/widgets/custom_toast.dart';
import 'package:firebase_demo/genaral/widgets/show_progress.dart';
import 'package:flutter/material.dart';
import 'package:firebase_demo/features/products/data/product_model.dart';
import 'package:firebase_demo/genaral/helpers/form_field_validators.dart';
import 'package:firebase_demo/genaral/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';

class ProductUpdateScreen extends StatefulWidget {
  final ProductModel product;

  const ProductUpdateScreen({super.key, required this.product});

  @override
  State<ProductUpdateScreen> createState() => _ProductUpdateScreenState();
}

class _ProductUpdateScreenState extends State<ProductUpdateScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController brandController = TextEditingController();
  final TextEditingController offerPriceController = TextEditingController();
  final TextEditingController mrpController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    nameController.text = widget.product.name;
    brandController.text = widget.product.brand;
    mrpController.text = widget.product.mrp.toString();
    offerPriceController.text = widget.product.offerPrice.toString();
    descriptionController.text = widget.product.description;
  }

  @override
  void dispose() {
    nameController.dispose();
    brandController.dispose();
    offerPriceController.dispose();
    mrpController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Update Product"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                controller: nameController,
                validator: FormFieldValidators.required,
                labelText: "Updated Name",
                hintText: " updated product name",
              ),
              const SizedBox(height: 10),
              CustomTextField(
                controller: brandController,
                validator: FormFieldValidators.required,
                labelText: "Updated Brand",
                hintText: "Enter updated brand name",
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: mrpController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'MRP is required';
                        }
                        final mrp = num.tryParse(value);
                        if (mrp == null || mrp <= 0) {
                          return 'Enter a valid MRP';
                        }
                        return null;
                      },
                      labelText: "Updated MRP",
                      hintText: "Enter MRP",
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CustomTextField(
                      controller: offerPriceController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Offer price is required';
                        }
                        final offerPrice = num.tryParse(value);
                        final mrp = num.tryParse(mrpController.text);
                        if (offerPrice == null || offerPrice <= 0) {
                          return 'Enter a valid offer price';
                        }
                        if (mrp != null && offerPrice > mrp) {
                          return 'Offer price must be less than MRP';
                        }
                        return null;
                      },
                      labelText: "Updated Offer Price",
                      hintText: "Enter offer price",
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              CustomTextField(
                controller: descriptionController,
                validator: FormFieldValidators.required,
                minLine: 3,
                labelText: "Updated Description",
                hintText: "Enter product description",
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) return;
                    setState(() {
                      _update(context);
                    });
                  },
                  child: const Text("Update Product"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _update(BuildContext context) async {
    final productName = nameController.text.trim();
    final brand = brandController.text.trim();
    final num? offerPrice = num.tryParse(offerPriceController.text.trim());
    final num? mrp = num.tryParse(mrpController.text.trim());
    final description = descriptionController.text.trim();
    // update Model
    final updatedProduct = widget.product.copyWith(
      name: productName,
      brand: brand,
      mrp: mrp,
      offerPrice: offerPrice,
      description: description,
    );
    showProgress();
    final navi = Navigator.of(context);
    await context.read<ProductProvider>().updateProduct(updatedProduct);
    navi.pop();
    CustomToast.showSuccess('Product updated successfully!');
  }
}
