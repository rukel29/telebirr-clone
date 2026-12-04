import 'dart:async';
import 'package:flutter/material.dart';

class PromoSlide {
  final String title;
  final String subtitle;
  final List<Color> gradient;
  final IconData? trailingIcon;
  const PromoSlide({required this.title, required this.subtitle, required this.gradient, this.trailingIcon});
}

const List<PromoSlide> kDefaultPromos = <PromoSlide>[
  PromoSlide(title: 'Zemen GEBEYA', subtitle: 'Where Ethiopia Shops Digitally', gradient: [Color(0xFF0E5A2E), Color(0xFF1E7A3E)], trailingIcon: Icons.storefront),
  PromoSlide(title: '5th Year Anniversary', subtitle: 'Play the Game and Win Big Reward', gradient: [Color(0xFFE0A800), Color(0xFF9CCC52)], trailingIcon: Icons.celebration),
  PromoSlide(title: 'DStv on SuperSport', subtitle: 'Up to 35% OFF on data & airtime', gradient: [Color(0xFF1E7A3E), Color(0xFF0E5A2E)], trailingIcon: Icons.sports_soccer),
  PromoSlide(title: 'telebirr Rewards', subtitle: 'Earn rewards on every transaction', gradient: [Color(0xFF1592D6), Color(0xFF0E7FBF)], trailingIcon: Icons.card_giftcard),
];

class AutoPromoCarousel extends StatefulWidget {
  final List<PromoSlide> slides;
  final double height;
  const AutoPromoCarousel({super.key, this.slides = kDefaultPromos, this.height = 116});
  @override
  State<AutoPromoCarousel> createState() => _AutoPromoCarouselState();
}

class _AutoPromoCarouselState extends State<AutoPromoCarousel> {
  late final PageController _pc;
  Timer? _timer;
  int _i = 0;

  @override
  void initState() {
    super.initState();
    _pc = PageController();
    _start();
  }

  void _start() {
    _timer?.cancel();
    if (widget.slides.length <= 1) return;
    _timer = Timer.periodic(const Duration(milliseconds: 3500), (_) {
      if (!_pc.hasClients) return;
      final next = (_i + 1) % widget.slides.length;
      _pc.animateToPage(next, duration: const Duration(milliseconds: 450), curve: Curves.easeInOut);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: widget.height,
          child: PageView.builder(
            controller: _pc,
            itemCount: widget.slides.length,
            onPageChanged: (v) {
              setState(() => _i = v);
              _start();
            },
            itemBuilder: (_, idx) => _buildSlide(widget.slides[idx]),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.slides.length, (idx) {
            final active = idx == _i;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: active ? 16 : 6,
              height: 6,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                color: active ? const Color(0xFF84C441) : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildSlide(PromoSlide s) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4),
    child: Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: s.gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  s.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  s.subtitle,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: 65,
                  height: 3,
                  decoration: BoxDecoration(
                    color: const Color(0xFF84C441),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 76,
            height: 92,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13),
              border: Border.all(
                color: Colors.white70,
                width: 2,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF0E5A2E),
                    Color(0xFF84C441),
                  ],
                ),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    s.trailingIcon ?? Icons.storefront,
                    color: Colors.white,
                    size: 31,
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'GEBEYA',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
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
