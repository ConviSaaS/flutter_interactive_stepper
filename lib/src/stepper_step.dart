/// A step in the interactive stepper widget.
class StepperStep {
  /// The step number (can be a string to support custom numbering).
  final String number;

  /// The main title of the step.
  final String title;

  /// A short description of the step.
  final String shortDescription;

  /// The detailed title shown when the step is expanded.
  final String detailedTitle;

  /// The detailed description shown when the step is expanded.
  final String detailedDescription;

  /// Optional list of detailed steps within this step.
  final List<String>? detailedSteps;

  /// Optional conclusion text for this step.
  final String? conclusion;

  /// Creates a new [StepperStep].
  const StepperStep({
    required this.number,
    required this.title,
    required this.shortDescription,
    required this.detailedTitle,
    required this.detailedDescription,
    this.detailedSteps,
    this.conclusion,
  });

  /// Creates a [StepperStep] from a map.
  factory StepperStep.fromMap(Map<String, dynamic> map) {
    return StepperStep(
      number: map['number'] as String,
      title: map['title'] as String,
      shortDescription: map['shortDescription'] as String,
      detailedTitle: map['detailedTitle'] as String,
      detailedDescription: map['detailedDescription'] as String,
      detailedSteps: map['detailedSteps'] as List<String>?,
      conclusion: map['conclusion'] as String?,
    );
  }

  /// Converts the [StepperStep] to a map.
  Map<String, dynamic> toMap() {
    return {
      'number': number,
      'title': title,
      'shortDescription': shortDescription,
      'detailedTitle': detailedTitle,
      'detailedDescription': detailedDescription,
      'detailedSteps': detailedSteps,
      'conclusion': conclusion,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is StepperStep &&
        other.number == number &&
        other.title == title &&
        other.shortDescription == shortDescription &&
        other.detailedTitle == detailedTitle &&
        other.detailedDescription == detailedDescription &&
        other.detailedSteps == detailedSteps &&
        other.conclusion == conclusion;
  }

  @override
  int get hashCode {
    return Object.hash(
      number,
      title,
      shortDescription,
      detailedTitle,
      detailedDescription,
      detailedSteps,
      conclusion,
    );
  }

  @override
  String toString() {
    return 'StepperStep(number: $number, title: $title)';
  }
}
