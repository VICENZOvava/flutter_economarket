import 'package:flutter/material.dart';

class ResponsiveLayout {
  ResponsiveLayout._();

  static double screenWidth(BuildContext context) =>
      MediaQuery.sizeOf(context).width;

  static bool getTabletLayout(BuildContext context) =>
      screenWidth(context) >= 700;

  static double scale(BuildContext context) =>
      (screenWidth(context) / 600).clamp(1.0, 1.25).toDouble();

  static double pagePadding(BuildContext context) {
    final width = screenWidth(context);
    if (width >= 1000) return 36;
    if (width >= 700) return 28;
    return 20;
  }

  static int productGridColumns(BuildContext context) {
    final width = screenWidth(context);
    if (width >= 1200) return 4;
    if (width >= 700) return 3;
    return 2;
  }

  static int marketGridColumns(double availableWidth) {
    if (availableWidth >= 900) return 7;
    if (availableWidth >= 700) return 6;
    if (availableWidth >= 520) return 5;
    return 4;
  }
}

class ResponsiveAppFrame extends StatelessWidget {
  final Widget child;

  const ResponsiveAppFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth.clamp(0.0, 1280.0).toDouble();
      return Center(
        child: SizedBox(
          width: width,
          height: constraints.maxHeight,
          child: child,
        ),
      );
    },
  );
}

class ResponsiveFormFrame extends StatelessWidget {
  final Widget child;
  final double maxWidth;

  const ResponsiveFormFrame({
    super.key,
    required this.child,
    this.maxWidth = 520,
  });

  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );
}
