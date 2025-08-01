import 'package:flutter/material.dart';

/// Theme configuration for the interactive stepper widget.
class StepperTheme {
  /// Primary color for active steps and highlights.
  final Color primaryColor;

  /// Color for completed steps.
  final Color successColor;

  /// Color for inactive/incomplete steps.
  final Color inactiveColor;

  /// Color for text elements.
  final Color textColor;

  /// Font family for the stepper text.
  final String fontFamily;

  /// Border radius for step containers.
  final double borderRadius;

  /// Creates a new [StepperTheme].
  const StepperTheme({
    this.primaryColor = const Color(0xFF2563EB),
    this.successColor = const Color(0xFF10B981),
    this.inactiveColor = const Color(0xFFF3F4F6),
    this.textColor = const Color(0xFF1F2937),
    this.fontFamily = 'Inter',
    this.borderRadius = 25.0,
  });

  /// Light theme with default colors.
  static const light = StepperTheme(
    primaryColor: Color(0xFF2563EB),
    successColor: Color(0xFF10B981),
    inactiveColor: Color(0xFFF3F4F6),
    textColor: Color(0xFF1F2937),
    fontFamily: 'Inter',
    borderRadius: 25.0,
  );

  /// Dark theme with appropriate colors.
  static const dark = StepperTheme(
    primaryColor: Color(0xFF3B82F6),
    successColor: Color(0xFF34D399),
    inactiveColor: Color(0xFF374151),
    textColor: Color(0xFFF9FAFB),
    fontFamily: 'Inter',
    borderRadius: 25.0,
  );

  /// Creates a copy of this theme with the given fields replaced.
  StepperTheme copyWith({
    Color? primaryColor,
    Color? successColor,
    Color? inactiveColor,
    Color? textColor,
    String? fontFamily,
    double? borderRadius,
  }) {
    return StepperTheme(
      primaryColor: primaryColor ?? this.primaryColor,
      successColor: successColor ?? this.successColor,
      inactiveColor: inactiveColor ?? this.inactiveColor,
      textColor: textColor ?? this.textColor,
      fontFamily: fontFamily ?? this.fontFamily,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StepperTheme &&
        other.primaryColor == primaryColor &&
        other.successColor == successColor &&
        other.inactiveColor == inactiveColor &&
        other.textColor == textColor &&
        other.fontFamily == fontFamily &&
        other.borderRadius == borderRadius;
  }

  @override
  int get hashCode {
    return Object.hash(
      primaryColor,
      successColor,
      inactiveColor,
      textColor,
      fontFamily,
      borderRadius,
    );
  }

  @override
  String toString() {
    return 'StepperTheme(primaryColor: $primaryColor, successColor: $successColor)';
  }
}
