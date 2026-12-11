import 'dart:convert';

import 'package:cipherlab/features/asymmetric/data/models/hybrid_step.dart';
import 'package:cipherlab/features/asymmetric/data/services/hybrid_service.dart';
import 'package:cipherlab/features/asymmetric/data/services/rsa_service.dart';
import 'package:cipherlab/features/asymmetric/presentation/widgets/copy_helper.dart';
import 'package:flutter/material.dart';

class HybridViewModel extends ChangeNotifier {
  TextEditingController messageController = TextEditingController(
    text: 'Meet me at the library',
  );
  final HybridService hybridService = HybridService();
  final RsaService rsaService = RsaService();

  dynamic rsaKeyPair;
  Map<String, dynamic>? encryptedEnvelope;

  bool isLoading = false;

  List<HybridStep> steps = [
    HybridStep(
      number: '01',
      title: 'Create a session key',
      subtitle: 'Generate a fresh 256-bit AES key.',
    ),
    HybridStep(
      number: '02',
      title: 'Encrypt the message',
      subtitle: 'AES-GCM → ciphertext + nonce + tag.',
    ),
    HybridStep(
      number: '03',
      title: 'Protect the session key',
      subtitle: 'RSA-OAEP → wrapped AES key.',
    ),
  ];

  int activeStep = 1;
  String resultTitle = 'Encrypted envelope · ready to share';
  String resultText = 'ciphertext + wrapped key';

  void selectStep(int index) {
    activeStep = index;
    notifyListeners();
  }

  void onMessageChanged(String value) {
    encryptedEnvelope = null;
    notifyListeners();
  }

 Future<void> encrypt() async {
    if (messageController.text.trim().isEmpty) {
      resultTitle = 'Error';
      resultText = 'Please enter a message.';
      notifyListeners();
      return;
    }

    try {
      isLoading = true;
      notifyListeners();

      // Generate RSA key pair
      rsaKeyPair = rsaService.generateKeys();

      // Perform hybrid encryption
      encryptedEnvelope = await hybridService.encrypt(
        messageController.text,
        rsaKeyPair,
      );

      resultTitle = 'Encrypted envelope · ready to share';
      resultText = jsonEncode(encryptedEnvelope);

      activeStep = 2;
    } catch (e) {
      resultTitle = 'Encryption failed';
      resultText = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> decrypt() async {
    if (encryptedEnvelope == null || rsaKeyPair == null) {
      resultTitle = 'No encrypted message';
      resultText = 'Encrypt a message first.';
      notifyListeners();
      return;
    }

    try {
      isLoading = true;
      notifyListeners();

      final decryptedMessage = await hybridService.decrypt(
        encryptedEnvelope!,
        rsaKeyPair,
      );

      resultTitle = 'Decrypted successfully';
      resultText = decryptedMessage;

      activeStep = 0;
    } catch (e) {
      resultTitle = 'Decryption failed';
      resultText = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> testWrongPrivateKey() async {
    if (encryptedEnvelope == null) {
      resultTitle = 'No encrypted message';
      resultText = 'Encrypt a message first.';
      notifyListeners();
      return;
    }

    try {
      isLoading = true;
      notifyListeners();

      // Generate a different RSA key pair
      final wrongKeyPair = rsaService.generateKeys();

      // Try decrypting with the wrong private key
      await hybridService.decrypt(
        encryptedEnvelope!,
        wrongKeyPair,
      );

      resultTitle = 'Unexpected result';
      resultText = 'Decryption succeeded with a wrong key.';
    } catch (e) {
      resultTitle = 'Wrong private key test';
      resultText = 'Test passed: decryption failed with the wrong private key.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void copy() {
    CopyHelper.copy(resultText);
  }

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }
}