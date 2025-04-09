import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:mima_flutter/core/constants/other_constants.dart';
import 'package:mima_flutter/presentation/widgets/mima_toast/mima_toast.dart';

class AppUtils {
  static Map<String, dynamic> extractUserData(String accessToken) {
    return JwtDecoder.decode(accessToken);
  }

  static void showOverlayEntry(BuildContext context, String message) {
    final OverlayState overlay = Overlay.of(context);
    final OverlayEntry overlayEntry = OverlayEntry(
      builder: (context) => MimaToast(message: message),
    );

    overlay.insert(overlayEntry);

    Future.delayed(AppConstants.toastDuration, () {
      overlayEntry.remove();
    });
  }
}
