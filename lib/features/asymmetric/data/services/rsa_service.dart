
import 'dart:convert';
import 'package:rsa_oaep_dart/rsa_oaep_dart.dart';

class RsaService {
  final RSAOAEP oaep = RSAOAEP(hash: SHA256Digest());

  dynamic generateKeys() {
    return RSAKeyUtils.generateKeyPair(bitLength: 2048);
  }

  int toyEncrypt(int message, int e, int n) {
    return modPow(message, e, n);
  }

  int toyDecrypt(int cipher, int d, int n) {
    return modPow(cipher, d, n);
  }

  String encrypt(String message, dynamic keyPair) {
    if (utf8.encode(message).length > 190) {
      throw Exception('Message exceeds 190 bytes.');
    }

    return oaep.encryptString(message, keyPair.publicKey);
  }

  String decrypt(String cipher, dynamic keyPair) {
    return oaep.decryptString(cipher, keyPair.privateKey);
  }

  int modPow(int base, int exponent, int mod) {
    int result = 1;
    int b = base % mod;
    int exp = exponent;

    while (exp > 0) {
      if (exp % 2 == 1) {
        result = (result * b) % mod;
      }

      exp ~/= 2;
      b = (b * b) % mod;
    }

    return result;
  }
}