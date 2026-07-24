import 'package:flutter/material.dart';

/// Reusable gradient promo card with optional trailing widget + page dots.
class PromoBanner extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Color> gradient;
  final Widget? trailing;
  final int dots;
  final int activeDot;
  const PromoBanner({
    super.key,
    required this.title,
    required this.subtitle,
    required this.gradient,
    this.trailing,
    this.dots = 0,
    this.activeDot = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        height: 116,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: gradient, begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text(subtitle, style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 12)),
            ]),
          ),
          if (trailing != null) trailing!,
        ]),
      ),
      if (dots > 0) ...[
        const SizedBox(height: 10),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(dots, (i) {
          final active = i == activeDot;
          return Container(
            width: active ? 16 : 6, height: 6,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            decoration: BoxDecoration(
              color: active ? const Color(0xFF84C441) : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(3),
            ),
          );
        })),
      ],
    ]);
  }
}