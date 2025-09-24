import 'package:flutter/foundation.dart';

/// Contact-related constants
class ContactConstants {
  ContactConstants._();

  /// Replace with your WhatsApp number in international format without spaces
  /// Example: +923001234567 for Pakistan
  static const String whatsappPhoneNumber = '+923355707333';

  /// Generates a WhatsApp deep link URI for the given message text
  static Uri buildWhatsAppUri(String message) {
    final String encoded = Uri.encodeComponent(message);
    // Use web-friendly link which works across platforms if the scheme is unavailable
    return Uri.parse('https://wa.me/${whatsappPhoneNumber.replaceAll('+', '')}?text=$encoded');
  }
}


