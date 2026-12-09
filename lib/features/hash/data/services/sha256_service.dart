import 'dart:convert';
import 'package:crypto/crypto.dart';

class Sha256Service {
  static String hash(String text) {
    return sha256.convert(utf8.encode(text)).toString();
  }
}