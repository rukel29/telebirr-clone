import 'package:flutter/material.dart';

class MarqueeText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final double height;
  final double speed;
  const MarqueeText({super.key, required this.text, required this.style, this.height = 28, this.speed = 40});
  @override
  State<MarqueeText> createState() => _MarqueeTextState();
}

class _MarqueeTextState extends State<MarqueeText> with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  final GlobalKey _k = GlobalKey();
  double _w = 0;
  static const double _gap = 80;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(seconds: 1));
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  void _measure() {
    if (!mounted) return;
    final ctx = _k.currentContext;
    if (ctx == null) return;
    final box = ctx.findRenderObject();
    if (box is RenderBox && box.hasSize) {
      final w = box.size.width;
      final total = w + _gap;
      _c.duration = Duration(milliseconds: (total / widget.speed * 1000).round());
      if (w != _w) setState(() => _w = w);
      if (!_c.isAnimating) _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final txt = Text(widget.text, style: widget.style, key: _k);
    if (_w == 0) {
      return SizedBox(height: widget.height, child: Align(alignment: Alignment.centerLeft, child: txt));
    }
    return SizedBox(
      height: widget.height,
      child: ClipRect(
        child: AnimatedBuilder(
          animation: _c,
          builder: (_, __) {
            final dx = -_c.value * (_w + _gap);
            return Stack(
              children: [
                Positioned(left: dx, top: 0, child: txt),
                Positioned(left: dx + _w + _gap, top: 0, child: Text(widget.text, style: widget.style)),
              ],
            );
          },
        ),
      ),
    );
  }
}