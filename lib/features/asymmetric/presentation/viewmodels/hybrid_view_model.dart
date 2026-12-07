import 'package:cipherlab/features/asymmetric/data/models/hybrid_step.dart';
import 'package:cipherlab/features/asymmetric/data/services/hybrid_service.dart';
import 'package:cipherlab/features/asymmetric/presentation/widgets/copy_helper.dart';
import 'package:flutter/material.dart';

class HybridViewModel extends ChangeNotifier {
  TextEditingController messageController = TextEditingController(
    text: 'Meet me at the library.',
  );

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

  void onMessageChanged(String value) {}

  void encrypt() {
    resultTitle = 'Encrypted envelope · ready to share';
    resultText = HybridService.encrypt(messageController.text);
    notifyListeners();
  }

  void decrypt() {
    resultTitle = 'Decrypted successfully';
    resultText = HybridService.decrypt(messageController.text);
    notifyListeners();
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