import 'package:flutter/material.dart';
import 'package:interactive_stepper/interactive_stepper.dart';

class LayoutComparisonExample extends StatefulWidget {
  const LayoutComparisonExample({super.key});

  @override
  State<LayoutComparisonExample> createState() =>
      _LayoutComparisonExampleState();
}

class _LayoutComparisonExampleState extends State<LayoutComparisonExample> {
  int currentStep = 2;
  bool isHorizontal = false;

  final List<StepperStep> steps = [
    StepperStep(
      number: '1',
      title: 'Setup',
      shortDescription: 'Project setup',
      detailedTitle: 'Project Setup',
      detailedDescription:
          'Initialize your project with the basic configuration.',
      detailedSteps: [
        'Create new project',
        'Install dependencies',
        'Configure settings',
        'Verify setup',
      ],
      conclusion: 'Your project is now ready for development!',
    ),
    StepperStep(
      number: '2',
      title: 'Configure',
      shortDescription: 'App configuration',
      detailedTitle: 'Configuration',
      detailedDescription:
          'Configure your application settings and preferences.',
      detailedSteps: [
        'Set up environment variables',
        'Configure database',
        'Set up authentication',
        'Configure logging',
      ],
      conclusion: 'Configuration complete and ready for deployment.',
    ),
    StepperStep(
      number: '3',
      title: 'Deploy',
      shortDescription: 'Deploy to production',
      detailedTitle: 'Deployment',
      detailedDescription: 'Deploy your application to production environment.',
      detailedSteps: [
        'Build production assets',
        'Run security checks',
        'Deploy to server',
        'Verify deployment',
      ],
      conclusion: 'Application successfully deployed to production.',
    ),
    StepperStep(
      number: '4',
      title: 'Monitor',
      shortDescription: 'Monitor performance',
      detailedTitle: 'Monitoring',
      detailedDescription: 'Monitor your application performance and health.',
      detailedSteps: [
        'Set up monitoring tools',
        'Configure alerts',
        'Monitor performance metrics',
        'Track user analytics',
      ],
      conclusion: 'Monitoring system is active and tracking performance.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Layout Comparison'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Layout Toggle
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Layout Configuration:',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: isHorizontal
                                ? null
                                : () {
                                    setState(() {
                                      isHorizontal = true;
                                    });
                                  },
                            icon: const Icon(Icons.horizontal_rule),
                            label: const Text('Horizontal'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: !isHorizontal
                                ? null
                                : () {
                                    setState(() {
                                      isHorizontal = false;
                                    });
                                  },
                            icon: const Icon(Icons.view_column),
                            label: const Text('Vertical'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Stepper Display
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Same Data, Different Layout:',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isHorizontal ? 'Horizontal Layout' : 'Vertical Layout',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey[600],
                            fontStyle: FontStyle.italic,
                          ),
                    ),
                    const SizedBox(height: 16),
                    InteractiveStepper(
                      steps: steps,
                      title: 'Project Workflow',
                      currentStep: currentStep,
                      isHorizontal: isHorizontal,
                      onStepTap: (index) {
                        setState(() {
                          currentStep = index;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Current Step Details
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Current Step Details:',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2563EB),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              steps[currentStep].number,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                steps[currentStep].detailedTitle,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                steps[currentStep].shortDescription,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      steps[currentStep].detailedDescription,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                        height: 1.4,
                      ),
                    ),
                    if (steps[currentStep].detailedSteps != null) ...[
                      const SizedBox(height: 12),
                      ...steps[currentStep]
                          .detailedSteps!
                          .map((detailStep) => Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.only(top: 6),
                                      width: 6,
                                      height: 6,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFF2563EB),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        detailStep,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color: Colors.black54,
                                          height: 1.4,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )),
                    ],
                    if (steps[currentStep].conclusion != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2563EB).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          steps[currentStep].conclusion!,
                          style: const TextStyle(
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                            color: Color(0xFF2563EB),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Navigation
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Navigation:',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: currentStep > 0
                                ? () {
                                    setState(() {
                                      currentStep--;
                                    });
                                  }
                                : null,
                            child: const Text('Previous'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: currentStep < steps.length - 1
                                ? () {
                                    setState(() {
                                      currentStep++;
                                    });
                                  }
                                : null,
                            child: const Text('Next'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Step ${currentStep + 1} of ${steps.length}',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.grey[600],
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
