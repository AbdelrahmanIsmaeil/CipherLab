
import 'package:cipherlab/core/utils/validators/cipher_validator.dart';
import 'package:cipherlab/features/hash/data/services/sha256_service.dart';
import 'package:flutter/material.dart';

class Sha256ViewModel extends ChangeNotifier {
  final Sha256Service sha256Service = Sha256Service();

  final TextEditingController inputController =
      TextEditingController(text: 'abc');

  String hashResult = '';

  void generateHash() {
    final error = CipherValidator.validateSha256Message(
    inputController.text,
  );

  if (error != null) {
    hashResult = error;
    notifyListeners();
    return;
  }
    hashResult = sha256Service.generateHash(inputController.text);
    notifyListeners();
  }

  void onInputChanged(String value) {
    hashResult = '';
    notifyListeners();
  }

  @override
  void dispose() {
    inputController.dispose();
    super.dispose();
  }
}