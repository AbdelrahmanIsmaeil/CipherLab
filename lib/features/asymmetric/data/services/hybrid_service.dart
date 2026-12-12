import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:rsa_oaep_dart/rsa_oaep_dart.dart';
class HybridService {
  final AesGcm aes = AesGcm.with256bits();
  final RSAOAEP rsa = RSAOAEP(hash: SHA256Digest());

  Future<Map<String, dynamic>> encrypt(
    String message,
    dynamic keyPair,
  ) async {
    final secretKey = await aes.newSecretKey();
    final aesKeyBytes = await secretKey.extractBytes();

    final nonce = aes.newNonce();

    final secretBox = await aes.encrypt(
      utf8.encode(message),
      secretKey: secretKey,
      nonce: nonce,
    );

    final encryptedAesKey = rsa.encrypt(
      Uint8List.fromList(aesKeyBytes),
      keyPair.publicKey,
    );

    return {
      'cipherText': base64Encode(secretBox.cipherText),
      'nonce': base64Encode(secretBox.nonce),
      'mac': base64Encode(secretBox.mac.bytes),
      'encryptedAesKey': base64Encode(encryptedAesKey),
    };
  }
  
  Future<String> decrypt(
    Map<String, dynamic> envelope,
    dynamic keyPair,
  ) async {
    final encryptedAesKey = base64Decode(
      envelope['encryptedAesKey'],
    );

    final aesKeyBytes = rsa.decrypt(
      Uint8List.fromList(encryptedAesKey),
      keyPair.privateKey,
    );

    final secretKey = SecretKey(aesKeyBytes);

    final secretBox = SecretBox(
      base64Decode(envelope['cipherText']),
      nonce: base64Decode(envelope['nonce']),
      mac: Mac(base64Decode(envelope['mac'])),
    );

    final decryptedBytes = await aes.decrypt(
      secretBox,
      secretKey: secretKey,
    );

    return utf8.decode(decryptedBytes);
  }
}