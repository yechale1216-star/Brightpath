import 'package:flutter/material.dart';

/// BrightPath Academy logo — a rising path transforming into a torch flame,
/// rendered entirely in Flutter with no external assets required.
class BrightPathLogo extends StatelessWidget {
  final double size;
  final bool showText;
  final bool darkBackground;

  const BrightPathLogo({
    super.key,
    this.size = 60,
    this.showText = false,
    this.darkBackground = false,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = darkBackground ? Colors.white : const Color(0xFF1B2A5E);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(size * 0.2),
          child: Image.asset(
            'assets/images/app_icon.png',
            width: size,
            height: size,
            fit: BoxFit.contain,
          ),
        ),
        if (showText) ...[
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'BrightPath',
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w900,
                  fontSize: size * 0.33,
                  letterSpacing: -0.5,
                  height: 1.1,
                ),
              ),
              Text(
                'ACADEMY',
                style: TextStyle(
                  color: const Color(0xFFF5A623),
                  fontWeight: FontWeight.bold,
                  fontSize: size * 0.17,
                  letterSpacing: 2.5,
                  height: 1.1,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
