import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:interactive_stepper/interactive_stepper.dart';

void main() {
  group('InteractiveStepper', () {
    late List<StepperStep> testSteps;

    setUp(() {
      testSteps = [
        StepperStep(
          number: '1',
          title: 'Step 1',
          shortDescription: 'First step',
          detailedTitle: 'Step 1 Details',
          detailedDescription: 'This is the first step description.',
        ),
        StepperStep(
          number: '2',
          title: 'Step 2',
          shortDescription: 'Second step',
          detailedTitle: 'Step 2 Details',
          detailedDescription: 'This is the second step description.',
        ),
      ];
    });

    testWidgets('renders correctly with basic steps', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: InteractiveStepper(steps: testSteps),
          ),
        ),
      );

      expect(find.text('Step 1'), findsOneWidget);
      expect(find.text('Step 2'), findsOneWidget);
      expect(find.text('Step 1 Details'), findsOneWidget);
    });

    testWidgets('shows title when provided', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: InteractiveStepper(
              steps: testSteps,
              title: 'Test Title',
            ),
          ),
        ),
      );

      expect(find.text('Test Title'), findsOneWidget);
    });

    testWidgets('hides title when showTitle is false', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: InteractiveStepper(
              steps: testSteps,
              title: 'Test Title',
              showTitle: false,
            ),
          ),
        ),
      );

      expect(find.text('Test Title'), findsNothing);
    });
  });

  group('StepperStep', () {
    test('creates step with required fields', () {
      final step = StepperStep(
        number: '1',
        title: 'Test Step',
        shortDescription: 'Short description',
        detailedTitle: 'Detailed Title',
        detailedDescription: 'Detailed description',
      );

      expect(step.number, '1');
      expect(step.title, 'Test Step');
      expect(step.shortDescription, 'Short description');
      expect(step.detailedTitle, 'Detailed Title');
      expect(step.detailedDescription, 'Detailed description');
    });

    test('creates step with optional fields', () {
      final step = StepperStep(
        number: '1',
        title: 'Test Step',
        shortDescription: 'Short description',
        detailedTitle: 'Detailed Title',
        detailedDescription: 'Detailed description',
        detailedSteps: ['Step 1', 'Step 2'],
        conclusion: 'Conclusion text',
      );

      expect(step.detailedSteps, ['Step 1', 'Step 2']);
      expect(step.conclusion, 'Conclusion text');
    });

    test('creates step from map', () {
      final map = {
        'number': '1',
        'title': 'Test Step',
        'shortDescription': 'Short description',
        'detailedTitle': 'Detailed Title',
        'detailedDescription': 'Detailed description',
        'detailedSteps': ['Step 1', 'Step 2'],
        'conclusion': 'Conclusion text',
      };

      final step = StepperStep.fromMap(map);

      expect(step.number, '1');
      expect(step.title, 'Test Step');
      expect(step.detailedSteps, ['Step 1', 'Step 2']);
      expect(step.conclusion, 'Conclusion text');
    });

    test('converts step to map', () {
      final step = StepperStep(
        number: '1',
        title: 'Test Step',
        shortDescription: 'Short description',
        detailedTitle: 'Detailed Title',
        detailedDescription: 'Detailed description',
        detailedSteps: ['Step 1', 'Step 2'],
        conclusion: 'Conclusion text',
      );

      final map = step.toMap();

      expect(map['number'], '1');
      expect(map['title'], 'Test Step');
      expect(map['detailedSteps'], ['Step 1', 'Step 2']);
      expect(map['conclusion'], 'Conclusion text');
    });
  });

  group('StepperTheme', () {
    test('creates theme with default values', () {
      const theme = StepperTheme();

      expect(theme.primaryColor, const Color(0xFF2563EB));
      expect(theme.successColor, const Color(0xFF10B981));
      expect(theme.fontFamily, 'Inter');
      expect(theme.borderRadius, 25.0);
    });

    test('creates theme with custom values', () {
      const theme = StepperTheme(
        primaryColor: Colors.red,
        successColor: Colors.green,
        fontFamily: 'Roboto',
        borderRadius: 30.0,
      );

      expect(theme.primaryColor, Colors.red);
      expect(theme.successColor, Colors.green);
      expect(theme.fontFamily, 'Roboto');
      expect(theme.borderRadius, 30.0);
    });

    test('light theme has correct default values', () {
      const theme = StepperTheme.light;

      expect(theme.primaryColor, const Color(0xFF2563EB));
      expect(theme.successColor, const Color(0xFF10B981));
      expect(theme.inactiveColor, const Color(0xFFF3F4F6));
    });

    test('dark theme has correct values', () {
      const theme = StepperTheme.dark;

      expect(theme.primaryColor, const Color(0xFF3B82F6));
      expect(theme.successColor, const Color(0xFF34D399));
      expect(theme.inactiveColor, const Color(0xFF374151));
      expect(theme.textColor, const Color(0xFFF9FAFB));
    });
  });
}
