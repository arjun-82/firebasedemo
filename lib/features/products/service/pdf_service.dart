// lib/services/pdf_service.dart
import 'dart:io';
import 'package:firebase_demo/features/products/presentation/provider/product_provider.dart';
import 'package:firebase_demo/genaral/widgets/custom_toast.dart';
import 'package:firebase_demo/genaral/widgets/show_progress.dart';
import 'package:firebase_demo/main.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';

class PdfService {
  Future<void> createSamplePdf({
    required ProductProvider productProvider,
  }) async {
    final context = navigatorKey.currentState!.context;
    showProgress();
    final navi = Navigator.of(context);
    final products = await productProvider.fetchProductAll();
    if (products == null || products.isEmpty) {
      CustomToast.showSuccess("No Product available");
      navi.pop();
      return;
    }
    final pdf = pw.Document();

    final startDate = DateFormat(
      'dd-MM-yyyy',
    ).format(productProvider.startDate ?? DateTime.now());
    final endDate = DateFormat(
      'dd-MM-yyyy',
    ).format(productProvider.endDate ?? DateTime.now());

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Padding(
            padding: const pw.EdgeInsets.all(32),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Center(
                  child: pw.Text(
                    'Productss PDF Document',
                    style: pw.TextStyle(
                      fontSize: 24,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),
                pw.Text(
                  'Date In Between:  $startDate to $endDate data Will Get Here',
                ),
                pw.SizedBox(height: 20),
                pw.ListView.separated(
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          product.name,
                          style: const pw.TextStyle(fontSize: 14),
                        ),
                        pw.Text(product.brand),
                        pw.Text(product.offerPrice.toString()),
                      ],
                    );
                  },
                  itemCount: productProvider.products.length,
                  separatorBuilder: (context, index) => pw.Divider(),
                ),
              ],
            ),
          );
        },
      ),
    );

    final output = await getTemporaryDirectory();
    final file = File("${output.path}/overall.pdf");

    await file.writeAsBytes(await pdf.save());

    await OpenFile.open(file.path);
    navi.pop();
  }
}
