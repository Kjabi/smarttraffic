import 'package:flutter/material.dart';

class ContrastHelper {
  // Returns black or white text depending on background color
  static Color getTextColor(Color background) {
    // Calculate luminance (perceived brightness)
    double luminance = background.computeLuminance();
    return luminance > 0.5 ? Colors.black : Colors.white;
  }
}
