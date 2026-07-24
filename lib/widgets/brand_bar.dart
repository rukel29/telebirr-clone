import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// The white top bar with the ethio telecom + telebirr marks (logos drawn in
/// code so no image assets are required).
class BrandBar extends StatelessWidget {
  const BrandBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.cardWhite,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [_EthioTelecomLogo(), _TelebirrLogo()],
      ),
    );
  }
}

class _EthioTelecomLogo extends StatelessWidget {
  const _EthioTelecomLogo();
  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      SizedBox(
        width: 26, height: 26,
        child: Stack(children: [
          Positioned.fill(child: Container(decoration: const BoxDecoration(color: AppTheme.brandGreen, shape: BoxShape.circle))),
          Positioned(right: -3, top: -3, child: Container(width: 18, height: 18, decoration: const BoxDecoration(color: AppTheme.cardWhite, shape: BoxShape.circle))),
          Positioned(left: 1, bottom: 1, child: Container(width: 12, height: 12, decoration: const BoxDecoration(color: AppTheme.actionBlue, shape: BoxShape.circle))),
        ]),
      ),
      const SizedBox(width: 7),
      const Text('ethio telecom', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.textDark, letterSpacing: 0.2)),
    ]);
  }
}

class _TelebirrLogo extends StatelessWidget {
  const _TelebirrLogo();
  @override
  Widget build(BuildContext context) {
    return const Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.auto_awesome, color: AppTheme.actionBlue, size: 22),
      SizedBox(width: 4),
      Text('telebirr', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.actionBlue, letterSpacing: 0.3)),
    ]);
  }
}