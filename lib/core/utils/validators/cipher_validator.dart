
import 'dart:convert';

class CipherValidator {
  // GENERAL VALIDATION

  static String? validateMessage(String message) {
    if (message.trim().isEmpty) {
      return 'Message is required';
    }
    return null;
  }

  static String? validateRequired(String value, String fieldName) {
    if (value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? validateHex(String value) {
    final hex = value.replaceAll(RegExp(r'\s+'), '');
    if (hex.isEmpty) {
      return 'Hexadecimal value is required';
    }
    if (hex.length.isOdd) {
      return 'Hexadecimal value must have an even length';
    }
    if (!RegExp(r'^[0-9a-fA-F]+$').hasMatch(hex)) {
      return 'Invalid hexadecimal format';
    }
    return null;
  }
  static String? validateEnglishLetters(String value) {
    if (value.trim().isEmpty) {
      return 'Text is required';
    }
    if (!RegExp(r'^[a-zA-Z]+$').hasMatch(value.replaceAll(' ', ''))) {
      return 'Only English letters are allowed';
    }
    return null;
  }

  // CAESAR CIPHER

  static String? validateCaesarMessage(String message) {
    return validateMessage(message);
  }
  static String? validateCaesarKey(String key) {
    if (key.trim().isEmpty) {
      return 'Shift key is required';
    }
    final value = int.tryParse(key.trim());
    if (value == null) {
      return 'Shift key must be a valid number';
    }
    if (int.tryParse(key.trim()) == null) {
      return 'Shift key must be a valid integer';
    }
    return null;
  }

  // MONOALPHABETIC CIPHER

  static String? validateMonoMessage(String message) {
    return validateMessage(message);
  }

  static String? validateMonoAlphabet(String alphabet) {
    final key = alphabet.trim().toUpperCase();
    if (key.isEmpty) {
      return 'Substitution alphabet is required';
    }
    if (!RegExp(r'^[A-Z]{26}$').hasMatch(key)) {
      return 'Substitution alphabet must contain exactly 26 English letters';
    }
    if (key.split('').toSet().length != 26) {
      return 'Each letter must appear exactly once';
    }
    return null;
  }

  // PLAYFAIR CIPHER

  static String? validatePlayfairMessage(
    String message, {
    bool isDecrypt = false,
  }) {
    if (message.trim().isEmpty) {
      return 'Message is required';
    }
    final clean = message.toUpperCase().replaceAll(
      RegExp(r'[^A-Z]'),
      '',
    );
    if (clean.isEmpty) {
      return 'Message must contain English letters';
    }
    if (isDecrypt && clean.length.isOdd) {
      return 'must contain an even number of letters';
    }
    return null;
  }

  static String? validatePlayfairKey(String keyword) {
    if (keyword.trim().isEmpty) {
      return 'Playfair keyword is required';
    }
    if (!RegExp(r'^[a-zA-Z]+$').hasMatch(keyword.trim())) {
      return 'Keyword must contain English letters only';
    }

    return null;
  }

  // COLUMNAR TRANSPOSITION

  static String? validateColumnarMessage(String message) {
    return validateMessage(message);
  }

  static String? validateColumnarKey(String key) {
    if (key.trim().isEmpty) {
      return 'Column order is required';
    }
    final trimmedKey = key.trim();
    final parts = trimmedKey.contains(RegExp(r'\s'))
        ? trimmedKey.split(RegExp(r'\s+'))
        : trimmedKey.split('');
    final numbers = <int>[];
    for (final part in parts) {
      final number = int.tryParse(part);
      if (number == null) {
        return 'key must contain numbers only';
      }
      if (number < 1) {
        return 'Column numbers must be positive';
      }
      numbers.add(number);
    }
    if (numbers.toSet().length != numbers.length) {
      return 'Column numbers must not be repeated';
    }
    final sortedNumbers = List<int>.from(numbers);
    sortedNumbers.sort();
    for (int i = 0; i < sortedNumbers.length; i++) {
      if (sortedNumbers[i] != i + 1) {
        return 'must be a valid from 1 to 4 without repetition';
      }
    }
    return null;
  }

  //  DES

  static String? validateDesMessage(
    String message, {
    required bool isHex,
  }) {
    if (message.isEmpty) {
      return 'DES input is required';
    }
    if (isHex) {
      final hex = message.replaceAll(RegExp(r'\s+'), '');
      if (!RegExp(r'^[0-9a-fA-F]{16}$').hasMatch(hex)) {
        return 'DES block must contain exactly 16 hexadecimal characters';
      }
    } else {
      if (utf8.encode(message).length != 8) {
        return 'DES block must contain exactly 8 bytes';
      }
    }
    return null;
  }

  static String? validateDesKey(
    String key, {
    required bool isHex,
  }) {
    if (key.isEmpty) {
      return 'DES key is required';
    }
    if (isHex) {
      final hex = key.replaceAll(RegExp(r'\s+'), '');
      if (!RegExp(r'^[0-9a-fA-F]{16}$').hasMatch(hex)) {
        return 'DES key must contain exactly 16 hexadecimal characters';
      }
    } else {
      if (utf8.encode(key).length != 8) {
        return 'DES key must contain exactly 8 bytes';
      }
    }
    return null;
  }

  // AES-GCM

  static String? validateAesMessage(String message) {
    return validateHex(message);
  }

  static String? validateAesKey(String key, int keySize) {
    if (key.trim().isEmpty) {
      return 'AES key is required';
    }
    if (![128, 192, 256].contains(keySize)) {
      return 'Unsupported AES key size';
    }
    final hex = key.replaceAll(RegExp(r'\s+'), '');
    if (!RegExp(r'^[0-9a-fA-F]+$').hasMatch(hex)) {
      return 'AES key must contain hexadecimal characters only';
    }
    final expectedLength = keySize ~/ 4;
    if (hex.length != expectedLength) {
      return 'AES-$keySize requires $expectedLength hexadecimal characters';
    }
    return null;
  }

  static String? validateAesCipherText(String cipherText) {
    return validateHex(cipherText);
  }

  static String? validateAesNonce(String nonce) {
    final error = validateHex(nonce);
    if (error != null) return error;
    final bytes = nonce.replaceAll(RegExp(r'\s+'), '').length ~/ 2;
    if (bytes != 12) {
      return 'AES-GCM nonce must contain 12 bytes';
    }
    return null;
  }

  static String? validateAesTag(String tag) {
    final error = validateHex(tag);
    if (error != null) return error;
    final bytes = tag.replaceAll(RegExp(r'\s+'), '').length ~/ 2;
    if (bytes != 16) {
      return 'AES-GCM authentication tag must contain 16 bytes';
    }
    return null;
  }

  //  RSA

  static String? validateRsaMessage(
    String message, {
    required bool isToyDemo,
    int modulus = 3233,
  }) {
    if (message.trim().isEmpty) {
      return 'RSA message is required';
    }
    if (isToyDemo) {
      final value = int.tryParse(message.trim());
      if (value == null) {
        return 'Toy RSA accepts integer messages only';
      }
      if (value < 0 || value >= modulus) {
        return 'Message must be between 0 and ${modulus - 1}.';
      }
    }

    return null;
  }

  static String? validateRsaKeyPair(dynamic keyPair) {
    if (keyPair == null) {
      return 'Please generate an RSA key pair first';
    }

    return null;
  }

  static String? validateRsaCipherText(
    String? cipherText, {
    required bool isToyDemo,
  }) {
    if (cipherText == null || cipherText.trim().isEmpty) {
      return 'There is no encrypted message to decrypt';
    }
    if (isToyDemo && int.tryParse(cipherText.trim()) == null) {
      return 'Invalid Toy RSA ciphertext';
    }
    return null;
  }

  // HYBRID ENCRYPTION

  static String? validateHybridMessage(String message) {
    return validateMessage(message);
  }

  static String? validateHybridKeyPair(dynamic keyPair) {
    if (keyPair == null) {
      return 'RSA key pair must be generated first';
    }

    return null;
  }

  static String? validateHybridEnvelope(
    Map<String, dynamic>? envelope,
  ) {
    if (envelope == null) {
      return 'Encrypted envelope is required';
    }
    const fields = [
      'cipherText',
      'nonce',
      'mac',
      'encryptedAesKey',
    ];
    for (final field in fields) {
      final value = envelope[field];
      if (value == null || value.toString().isEmpty) {
        return 'Missing envelope field: $field';
      }
      try {
        base64Decode(value.toString());
      } catch (e) {
        return 'Invalid Base64 data in $field';
      }
    }
    return null;
  }

  // SHA-256

  static String? validateSha256Message(String message) {
    if (message.trim().isEmpty) {
      return 'Message is required';
    }
    return null;
  }

  //  HMAC-SHA256

  static String? validateHmacMessage(String message) {
    if (message.trim().isEmpty) {
      return 'Message is required';
    }
    return null;
  }

  static String? validateHmacKey(String key) {
    if (key.isEmpty) {
      return 'Secret key is require';
    }
    return null;
  }

  static String? validateHmacTag(String tag) {
    if (tag.trim().isEmpty) {
      return 'Generate an HMAC tag before verification';
    }
    if (!RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(tag.trim())) {
      return 'Invalid HMAC-SHA256 tag format';
    }
    return null;
  }

  //  OTP (HOTP / TOTP)

  static String? validateOtpSecret(String secret) {
    if (secret.trim().isEmpty) {
      return 'OTP secret is required';
    }
    final cleanSecret = secret.trim().replaceAll(' ', '');
    if (!RegExp(r'^[A-Z2-7]+=*$', caseSensitive: false)
        .hasMatch(cleanSecret)) {
      return 'OTP secret must use valid Base32 characters';
    }
    return null;
  }

  static String? validateOtpCode(String code) {
    if (code.trim().isEmpty) {
      return 'OTP code is required';
    }
    if (!RegExp(r'^\d{6}$').hasMatch(code.trim())) {
      return 'OTP code must contain exactly 6 digits';
    }
    return null;
  }

  static String? validateHotpCounter(String counter) {
    if (counter.trim().isEmpty) {
      return 'HOTP counter is required';
    }
    final value = int.tryParse(counter.trim());
    if (value == null || value < 0) {
      return 'HOTP counter must be a non-negative integer';
    }
    return null;
  }
}