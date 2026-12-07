import 'package:flutter/services.dart';

class CopyHelper {
  static void copy(String text) {
    Clipboard.setData(ClipboardData(text: text));
  }
}