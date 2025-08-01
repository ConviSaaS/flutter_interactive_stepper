import 'package:flutter/material.dart';
import 'stepper_step.dart';
import 'stepper_theme.dart';

/// A beautiful and customizable interactive stepper widget.
class InteractiveStepper extends StatefulWidget {
  /// The list of steps to display.
  final List<StepperStep> steps;

  /// Optional title for the stepper.
  final String? title;

  /// Whether to show the title. Defaults to true if title is provided.
  final bool showTitle;

  /// Theme configuration for the stepper.
  final StepperTheme theme;

  /// Callback when a step is tapped.
  final void Function(int index)? onStepTap;

  /// The currently active step index.
  final int currentStep;

  /// Whether to display the stepper in horizontal layout.
  /// When true, shows a compact horizontal stepper with progress bar.
  /// When false, shows the traditional vertical expandable stepper.
  final bool isHorizontal;

  /// Creates a new [InteractiveStepper].
  const InteractiveStepper({
    super.key,
    required this.steps,
    this.title,
    this.showTitle = true,
    this.theme = const StepperTheme(),
    this.onStepTap,
    this.currentStep = 0,
    this.isHorizontal = false,
  });

  @override
  State<InteractiveStepper> createState() => _InteractiveStepperState();
}

class _InteractiveStepperState extends State<InteractiveStepper>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: widget.isHorizontal
          ? _buildHorizontalStepper()
          : _buildVerticalStepper(),
    );
  }

  Widget _buildVerticalStepper() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null && widget.showTitle) ...[
          Text(
            widget.title!,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: widget.theme.textColor,
              fontFamily: widget.theme.fontFamily,
            ),
          ),
          const SizedBox(height: 24),
        ],
        ...widget.steps.asMap().entries.map((entry) {
          final index = entry.key;
          final step = entry.value;
          final isActive = index == widget.currentStep;
          final isCompleted = index < widget.currentStep;

          return _StepWidget(
            step: step,
            index: index,
            isActive: isActive,
            isCompleted: isCompleted,
            theme: widget.theme,
            onTap: () => widget.onStepTap?.call(index),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildHorizontalStepper() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null && widget.showTitle) ...[
          Text(
            widget.title!,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: widget.theme.textColor,
              fontFamily: widget.theme.fontFamily,
            ),
          ),
          const SizedBox(height: 16),
        ],
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(widget.theme.borderRadius),
            border: Border.all(
              color: Colors.grey.withValues(alpha: 0.2),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            children: [
              // Progress Bar
              Container(
                height: 3,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(2),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: (widget.currentStep + 1) / widget.steps.length,
                  child: Container(
                    decoration: BoxDecoration(
                      color: widget.theme.primaryColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Horizontal Steps
              Row(
                children: widget.steps.asMap().entries.map((entry) {
                  final index = entry.key;
                  final step = entry.value;
                  final isCompleted = index < widget.currentStep;
                  final isActive = index == widget.currentStep;

                  return Expanded(
                    child: _HorizontalStepWidget(
                      step: step,
                      index: index,
                      isActive: isActive,
                      isCompleted: isCompleted,
                      theme: widget.theme,
                      onTap: () => widget.onStepTap?.call(index),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StepWidget extends StatefulWidget {
  final StepperStep step;
  final int index;
  final bool isActive;
  final bool isCompleted;
  final StepperTheme theme;
  final VoidCallback? onTap;

  const _StepWidget({
    required this.step,
    required this.index,
    required this.isActive,
    required this.isCompleted,
    required this.theme,
    this.onTap,
  });

  @override
  State<_StepWidget> createState() => _StepWidgetState();
}

class _StepWidgetState extends State<_StepWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTap() {
    if (widget.onTap != null) {
      _controller.forward().then((_) => _controller.reverse());
      widget.onTap!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: GestureDetector(
            onTap: _onTap,
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _getBackgroundColor(),
                borderRadius: BorderRadius.circular(widget.theme.borderRadius),
                border: Border.all(
                  color: _getBorderColor(),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _buildStepNumber(),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.step.title,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: widget.theme.textColor,
                                fontFamily: widget.theme.fontFamily,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.step.shortDescription,
                              style: TextStyle(
                                fontSize: 14,
                                color: widget.theme.textColor
                                    .withValues(alpha: 0.7),
                                fontFamily: widget.theme.fontFamily,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (widget.isCompleted)
                        Icon(
                          Icons.check_circle,
                          color: widget.theme.successColor,
                          size: 24,
                        ),
                    ],
                  ),
                  if (widget.isActive) ...[
                    const SizedBox(height: 16),
                    Text(
                      widget.step.detailedTitle,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: widget.theme.textColor,
                        fontFamily: widget.theme.fontFamily,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.step.detailedDescription,
                      style: TextStyle(
                        fontSize: 14,
                        color: widget.theme.textColor.withValues(alpha: 0.8),
                        fontFamily: widget.theme.fontFamily,
                      ),
                    ),
                    if (widget.step.detailedSteps != null) ...[
                      const SizedBox(height: 12),
                      ...widget.step.detailedSteps!.map((detailStep) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.circle,
                                  size: 6,
                                  color: widget.theme.primaryColor,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    detailStep,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: widget.theme.textColor
                                          .withValues(alpha: 0.7),
                                      fontFamily: widget.theme.fontFamily,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )),
                    ],
                    if (widget.step.conclusion != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color:
                              widget.theme.primaryColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          widget.step.conclusion!,
                          style: TextStyle(
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                            color: widget.theme.primaryColor,
                            fontFamily: widget.theme.fontFamily,
                          ),
                        ),
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStepNumber() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: _getStepNumberColor(),
        shape: BoxShape.circle,
        border: Border.all(
          color: _getStepNumberBorderColor(),
          width: 2,
        ),
      ),
      child: Center(
        child: Text(
          widget.step.number,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: _getStepNumberTextColor(),
            fontFamily: widget.theme.fontFamily,
          ),
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    if (widget.isActive) {
      return widget.theme.primaryColor.withValues(alpha: 0.05);
    } else if (widget.isCompleted) {
      return widget.theme.successColor.withValues(alpha: 0.05);
    }
    return widget.theme.inactiveColor;
  }

  Color _getBorderColor() {
    if (widget.isActive) {
      return widget.theme.primaryColor;
    } else if (widget.isCompleted) {
      return widget.theme.successColor;
    }
    return Colors.grey.withValues(alpha: 0.3);
  }

  Color _getStepNumberColor() {
    if (widget.isActive) {
      return widget.theme.primaryColor;
    } else if (widget.isCompleted) {
      return widget.theme.successColor;
    }
    return Colors.grey.withValues(alpha: 0.3);
  }

  Color _getStepNumberBorderColor() {
    if (widget.isActive) {
      return widget.theme.primaryColor;
    } else if (widget.isCompleted) {
      return widget.theme.successColor;
    }
    return Colors.grey.withValues(alpha: 0.5);
  }

  Color _getStepNumberTextColor() {
    if (widget.isActive || widget.isCompleted) {
      return Colors.white;
    }
    return Colors.grey;
  }
}

class _HorizontalStepWidget extends StatefulWidget {
  final StepperStep step;
  final int index;
  final bool isActive;
  final bool isCompleted;
  final StepperTheme theme;
  final VoidCallback? onTap;

  const _HorizontalStepWidget({
    required this.step,
    required this.index,
    required this.isActive,
    required this.isCompleted,
    required this.theme,
    this.onTap,
  });

  @override
  State<_HorizontalStepWidget> createState() => _HorizontalStepWidgetState();
}

class _HorizontalStepWidgetState extends State<_HorizontalStepWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTap() {
    if (widget.onTap != null) {
      _controller.forward().then((_) => _controller.reverse());
      widget.onTap!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: GestureDetector(
            onTap: _onTap,
            child: Column(
              children: [
                // Step Circle
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: _getStepNumberColor(),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _getStepNumberBorderColor(),
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: widget.isCompleted
                        ? Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 16,
                          )
                        : Text(
                            widget.step.number,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: _getStepNumberTextColor(),
                              fontFamily: widget.theme.fontFamily,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 8),

                // Step Title
                Text(
                  widget.step.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: widget.isActive || widget.isCompleted
                        ? widget.theme.textColor
                        : widget.theme.textColor.withValues(alpha: 0.6),
                    fontFamily: widget.theme.fontFamily,
                  ),
                ),
                const SizedBox(height: 4),

                // Step Description (truncated)
                Text(
                  widget.step.shortDescription,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10,
                    color: widget.theme.textColor.withValues(alpha: 0.5),
                    fontFamily: widget.theme.fontFamily,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Color _getStepNumberColor() {
    if (widget.isActive) {
      return widget.theme.primaryColor;
    } else if (widget.isCompleted) {
      return widget.theme.successColor;
    }
    return Colors.grey.withValues(alpha: 0.3);
  }

  Color _getStepNumberBorderColor() {
    if (widget.isActive) {
      return widget.theme.primaryColor;
    } else if (widget.isCompleted) {
      return widget.theme.successColor;
    }
    return Colors.grey.withValues(alpha: 0.5);
  }

  Color _getStepNumberTextColor() {
    if (widget.isActive || widget.isCompleted) {
      return Colors.white;
    }
    return Colors.grey;
  }
}
