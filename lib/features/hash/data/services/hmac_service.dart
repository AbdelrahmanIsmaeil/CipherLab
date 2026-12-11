
import 'dart:convert';
import 'package:crypto/crypto.dart';

class HmacService {
  String generateHmac(String message, String key) {
    final hmac = Hmac(sha256, utf8.encode(key));

    final digest = hmac.convert(utf8.encode(message));

    return digest.toString();
  }

  bool verifyHmac(
    String message,
    String key,
    String originalHmac,
  ) {
    final newHmac = generateHmac(message, key);

    return newHmac == originalHmac;
  }
}