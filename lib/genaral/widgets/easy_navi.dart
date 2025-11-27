import 'package:firebase_demo/main.dart';
import 'package:flutter/material.dart';

class EasyNavi {
  static final context = navigatorKey.currentState!.context;

 static Future<T?> push<T>(Widget child) async {
    final result = await Navigator.push<T>(
      context,
      MaterialPageRoute(
        builder: (context) => child,
      ),
    );
    return result;
  }

 static Future<T?> pushAndRemoveUntil<T>(
    Widget child, {
    bool Function(Route<dynamic>)? predicate,
  }) async {
    final result = await Navigator.pushAndRemoveUntil<T>(
      context,
      MaterialPageRoute(builder: (context) => child),
      predicate ?? (route) => false,
    );
    return result;
  }

  /// Replace the current screen with a new one.
 static Future<T?> pushReplacement<T, TO>({
    required Widget child,
    TO? result,
  }) async {
    final replaced = await Navigator.pushReplacement<T, TO>(
      context,
      MaterialPageRoute(builder: (context) => child),
      result: result,
    );
    return replaced;
  }

  /// Pop the current screen with an optional result of type [T].
 static void pop<T extends Object?>([T? result]) {
    Navigator.pop<T>(context, result);
  }
}
