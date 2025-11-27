import 'package:firebase_demo/features/products/data/product_model.dart';
import 'package:firebase_demo/features/products/presentation/provider/product_provider.dart';
import 'package:firebase_demo/genaral/helpers/form_field_validators.dart';
import 'package:firebase_demo/genaral/widgets/custom_text_field.dart';
import 'package:firebase_demo/genaral/widgets/custom_toast.dart';
import 'package:firebase_demo/genaral/widgets/show_progress.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductUploadinScreen extends StatefulWidget {
  const ProductUploadinScreen({super.key, required this.onBack});
  final void Function(bool) onBack;

  @override
  State<ProductUploadinScreen> createState() => _ProductUploadinScreenState();
}

bool isUploaded = false;
final TextEditingController nameController = TextEditingController();
final TextEditingController brandController = TextEditingController();
final TextEditingController offerPriceController = TextEditingController();
final TextEditingController mrpController = TextEditingController();
final TextEditingController descriptionController = TextEditingController();

GlobalKey<FormState> _formKey = GlobalKey<FormState>();

@override
void dispose() {
  nameController.dispose();
  brandController.dispose();
  offerPriceController.dispose();
  mrpController.dispose();
  descriptionController.dispose();
}

class _ProductUploadinScreenState extends State<ProductUploadinScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          widget.onBack(isUploaded);
        }
      },

      child: Scaffold(
        appBar: AppBar(title: Text("Product Upload"), centerTitle: true),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(8),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                CustomTextField(
                  controller: nameController,
                  validator: (value) => FormFieldValidators.required(value),
                  labelText: "Product Name",
                  hintText: "Enter Product Name",
                ),
                SizedBox(height: 10),
                CustomTextField(
                  controller: brandController,
                  validator: (value) => FormFieldValidators.required(value),
                  labelText: "Product Brand",
                  hintText: "Enter Product Brand",
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: mrpController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'MRP is required';
                          }
                          final mrp = num.tryParse(value) ?? 0;
                          if (mrp == 0) {
                            return 'MRP cannot be zero';
                          }
                          return null;
                        },
                        labelText: "Product MRP",
                        hintText: "Enter Product MRP",
                        keyboardType: TextInputType.number,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: CustomTextField(
                        controller: offerPriceController,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Offer price is required';
                          }

                          final offerPrice = num.tryParse(value) ?? 0;
                          final mrp = num.tryParse(mrpController.text) ?? 0;

                          if (offerPrice == 0) {
                            return 'Offer price cannot be zero';
                          }

                          if (mrp != 0 && offerPrice > mrp) {
                            return 'Offer price must be less than MRP';
                          }

                          return null;
                        },
                        labelText: "Offer Price",
                        hintText: "Enter Product Offer Price",
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                CustomTextField(
                  controller: descriptionController,
                  validator: (value) => FormFieldValidators.required(value),
                  minLine: 3,
                  labelText: "Product Description",
                  hintText: "Enter Product Description",
                ),
                SizedBox(height: 50),

                SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      if (!_formKey.currentState!.validate()) {
                        CustomToast.showError('your missing a field');
                        return;
                      }

                      _submit(context);
                    },
                    icon: Icon(Icons.upload),
                    label: Text("Upload Product"),
                    iconAlignment: IconAlignment.end,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _submit(BuildContext context) async {
    final productName = nameController.text.trim();
    final brand = brandController.text.trim();
    final num? offerPrice = num.tryParse(offerPriceController.text.trim());
    final num? mrp = num.tryParse(mrpController.text.trim());
    final description = descriptionController.text.trim();

    final newProduct = ProductModel(
      name: productName,
      brand: brand,
      offerPrice: offerPrice ?? 0,
      mrp: mrp ?? 0,
      description: description,
    );
    final productProvider = Provider.of<ProductProvider>(
      context,
      listen: false,
    );
    // final prod = context.watch<ProductProvider>();
    showProgress();
    final navi = Navigator.of(context);

    await productProvider.addProduct(
      productModel: newProduct,
      success: () {
        CustomToast.showSuccess('Product added successfully!');
        isUploaded = true;
      },
      failure: (msg) {
        CustomToast.showSuccess(msg);
      },
    );

    navi.pop();

    setState(() {
      clear();
    });
  }

  void clear() {
    nameController.clear();
    brandController.clear();
    offerPriceController.clear();
    mrpController.clear();
    descriptionController.clear();
  }
}
