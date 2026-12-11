import 'dart:convert';
import 'package:crypto/crypto.dart';

class Sha256Service {
  String generateHash(String message) {
    final bytes = utf8.encode(message);
    final digest = sha256.convert(bytes);

    return digest.toString();
  }
}