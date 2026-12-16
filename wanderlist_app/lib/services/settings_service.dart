import 'package:flutter/foundation.dart';

/// App settings for the current session. Each value is a [ValueNotifier],
/// so the widgets that show it rebuild as soon as it changes.
class SettingsService {
  static final ValueNotifier<bool> showPhoneNumbers = ValueNotifier(true);

  static void reset() {
    showPhoneNumbers.value = true;
  }
}
