
import 'dart:async';
import 'package:flutter/material.dart';

class PromoSlide {
  final String title;
  final String subtitle;
  final List<Color> gradient;
  final IconData? trailingIcon;
  final String? image;

  const PromoSlide({
    required this.title,
    required this.subtitle,
    required this.gradient,
    this.trailingIcon,
    this.image,
  });
}

const List<PromoSlide> kDefaultPromos = <PromoSlide>[
  PromoSlide(
    title: 'Link your telebirr with FAYDA',
    subtitle: 'Link your telebirr with National ID',
    gradient: [
      Color(0xFF07546A),
      Color(0xFF1592A0),
    ],
    trailingIcon: Icons.verified_user,
    image: 'images/fayda_banner.jpg',
  ),
  PromoSlide(
    title: 'Zemen GEBEYA',
    subtitle: 'Where Ethiopia Shops Digitally',
    gradient: [
      Color(0xFF0E5A2E),
      Color(0xFF1E7A3E),
    ],
    trailingIcon: Icons.storefront,
    image: 'images/zemen_gebeya_banner.jpg',
  ),
];

class AutoPromoCarousel extends StatefulWidget {
  final List<PromoSlide> slides;
  final double height;

  const AutoPromoCarousel({
    super.key,
    this.slides = kDefaultPromos,
    this.height = 116,
  });

  @override
  State<AutoPromoCarousel> createState() =>
      _AutoPromoCarouselState();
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

    _timer = Timer.periodic(
      const Duration(milliseconds: 3500),
      (_) {
        if (!mounted || !_pc.hasClients) return;

        final next = (_i + 1) % widget.slides.length;

        _pc.animateToPage(
          next,
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeInOut,
        );
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.slides.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: widget.height,
          width: double.infinity,
          child: PageView.builder(
            controller: _pc,
            itemCount: widget.slides.length,
            onPageChanged: (v) {
              setState(() => _i = v);
              _start();
            },
            itemBuilder: (context, index) {
              return _buildSlide(widget.slides[index]);
            },
          ),
        ),

        const SizedBox(height: 10),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.slides.length,
            (index) {
              final active = index == _i;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: active ? 16 : 6,
                height: 6,
                margin: const EdgeInsets.symmetric(
                  horizontal: 3,
                ),
                decoration: BoxDecoration(
                  color: active
                      ? const Color(0xFF84C441)
                      : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(3),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSlide(PromoSlide slide) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          width: double.infinity,
          height: widget.height,
          child: slide.image != null
              ? Image.asset(
                  slide.image!,
                  width: double.infinity,
                  height: widget.height,
                  fit: BoxFit.contain,
                  alignment: Alignment.center,
                  gaplessPlayback: true,
                  filterQuality: FilterQuality.high,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: slide.gradient,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.broken_image,
                        color: Colors.white,
                        size: 40,
                      ),
                    );
                  },
                )
              : Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: slide.gradient,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    slide.trailingIcon ?? Icons.storefront,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
        ),
      ),
    );
  }
}
