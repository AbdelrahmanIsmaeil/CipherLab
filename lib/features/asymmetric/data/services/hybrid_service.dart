// Demo only: shows the shape of a hybrid-encryption result.
// Real AES-GCM + RSA-OAEP needs a crypto library (or your own implementation);
// replace these two methods when you add it.
class HybridService {
  static String encrypt(String message) {
    return 'ciphertext + wrapped key';
  }

  static String decrypt(String envelope) {
    return 'Meet me at the library.';
  }
}