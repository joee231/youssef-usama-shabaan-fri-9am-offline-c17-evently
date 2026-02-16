import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'app_colors.dart';

class AppToast {
  static Future<void> show(
    String message, {
    ToastGravity gravity = ToastGravity.BOTTOM,
    Color? backgroundColor,
    Color textColor = Colors.white,
  }) async {
    try {
      await Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: gravity,
        backgroundColor: backgroundColor ?? AppColors.mainColor,
        textColor: textColor,
        fontSize: 14,
      );
    } catch (e) {

      if (kDebugMode) {
        debugPrint('Toast: $message ($e)');
      }
    }
  }
}
