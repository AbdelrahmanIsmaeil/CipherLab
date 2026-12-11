
import 'package:otp_auth/otp_auth.dart';

class OTPService {
  static const int period = 30;
  static const int digits = 6;

  String generateTotp(String secret) {
    final totp = TOTP(
      secret: secret,
      digits: digits,
      period: period,
      algorithm: OTPAlgorithm.sha1,
    );

    return totp.now();
  }

  bool verifyTotp(String secret, String code) {
    final totp = TOTP(
      secret: secret,
      digits: digits,
      period: period,
      algorithm: OTPAlgorithm.sha1,
    );

    return totp.verify(code, window: 1);
  }

  String generateHotp(String secret, int counter) {
    final hotp = HOTP(
      secret: secret,
      digits: digits,
      algorithm: OTPAlgorithm.sha1,
    );

    return hotp.at(counter);
  }

  bool verifyHotp(String secret, String code, int counter) {
    final hotp = HOTP(
      secret: secret,
      digits: digits,
      algorithm: OTPAlgorithm.sha1,
    );

    return hotp.verify(code, counter);
  }

  int getRemainingSeconds(String secret) {
    final totp = TOTP(
      secret: secret,
      digits: digits,
      period: period,
      algorithm: OTPAlgorithm.sha1,
    );

    return totp.remaining;
  }
}