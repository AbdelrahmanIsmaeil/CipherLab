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
    // 1. Generate AES-256 key
    final secretKey = await aes.newSecretKey();
    final aesKeyBytes = await secretKey.extractBytes();

    // 2. Encrypt message using AES-GCM
    final nonce = aes.newNonce();

    final secretBox = await aes.encrypt(
      utf8.encode(message),
      secretKey: secretKey,
      nonce: nonce,
    );

    // 3. Protect AES key using RSA-OAEP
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
    // 1. Recover the AES key using RSA private key
    final encryptedAesKey = base64Decode(
      envelope['encryptedAesKey'],
    );

    final aesKeyBytes = rsa.decrypt(
      Uint8List.fromList(encryptedAesKey),
      keyPair.privateKey,
    );

    // 2. Reconstruct the AES secret key
    final secretKey = SecretKey(aesKeyBytes);

    // 3. Reconstruct the encrypted package
    final secretBox = SecretBox(
      base64Decode(envelope['cipherText']),
      nonce: base64Decode(envelope['nonce']),
      mac: Mac(base64Decode(envelope['mac'])),
    );

    // 4. Decrypt and verify using AES-GCM
    final decryptedBytes = await aes.decrypt(
      secretBox,
      secretKey: secretKey,
    );

    return utf8.decode(decryptedBytes);
  }
}