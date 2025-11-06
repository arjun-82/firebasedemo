import 'package:flutter/material.dart';

void showProgrss(BuildContext context, {String message = "Please wait..."}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) {
      return PopScope(
        canPop: false,
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(width: 20),
                Flexible(
                  child: Text(message, style: const TextStyle(fontSize: 16)),
                ),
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
