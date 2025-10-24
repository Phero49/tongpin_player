import 'package:flutter/material.dart';

/// Returns a portion of the screen width based on the given [percentage].
///
/// Example:
/// ```dart
/// double halfWidth = getWidthPercentage(context, 0.5);
/// ```
/// This returns half of the screen width.
double getWidthPercentage(BuildContext context, double percentage) {
  // get the total screen width
  final screenWidth = MediaQuery.of(context).size.width;

  // multiply by the percentage to get the desired width
  return screenWidth * percentage;
}
