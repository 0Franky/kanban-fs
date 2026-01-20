import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Badge widget for displaying complexity (XS, S, M, L, XL)
class ComplexityBadge extends StatelessWidget {
  final String complexity;

  const ComplexityBadge({
    super.key,
    required this.complexity,
  });

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.getComplexityColor(complexity);
    final displayText = complexity.toUpperCase();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        displayText,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
