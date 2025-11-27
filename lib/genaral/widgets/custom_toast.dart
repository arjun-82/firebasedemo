// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class CustomToast {
  static void showSuccess(String message) {
    _showToast(message, Colors.greenAccent.shade700, Icons.check_circle);
  }

  static void showError(String message) {
    _showToast(message, Colors.redAccent.shade700, Icons.error);
  }

  static void showWarning(String message) {
    _showToast(
      message,
      Colors.orangeAccent.shade700,
      Icons.warning_amber_rounded,
    );
  }

  static void showInfo(String message) {
    _showToast(message, Colors.blueAccent.shade700, Icons.info);
  }

  static void _showToast(String message, Color bgColor, IconData icon) {
    Fluttertoast.showToast(
      msg: "",
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.TOP,
      backgroundColor: Colors.transparent,
      textColor: Colors.white,
      fontSize: 16.0,
      timeInSecForIosWeb: 2,
      webBgColor: "transparent",
      webShowClose: false,
    );
    _showOverlay(bgColor, icon, message);
  }

  static void _showOverlay(Color bgColor, IconData icon, String message) {
    final overlay = OverlayEntry(
      builder: (context) => Positioned(
        top: 50,
        left: 20,
        right: 20,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: bgColor.withOpacity(0.95),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: bgColor.withOpacity(0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: Colors.white),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    message,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    final overlayState = Overlay.of(
      WidgetsBinding.instance.focusManager.primaryFocus!.context!,
      rootOverlay: true,
    );
    overlayState.insert(overlay);

    Future.delayed(const Duration(seconds: 2), () {
      overlay.remove();
    });
  }
}
