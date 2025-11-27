import 'package:firebase_demo/main.dart';
import 'package:flutter/material.dart';

void showProgress({String message = "Please wait..."}) {
  final context = navigatorKey.currentState!.context;
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) {
      return PopScope(
        canPop: false,
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          insetPadding: EdgeInsets.symmetric(horizontal: 100),

          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(width: 20),
                Text(message, style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ),
      );
    },
  );
}







  


// class ProgressDialog {

  // static void hide(BuildContext context) {
  //   Navigator.of(context, rootNavigator: true).pop();
  // }
// }
