import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BalanceCard extends StatelessWidget {
  final double balance;
  const BalanceCard({super.key, required this.balance});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      _BalanceLine(label: 'Balance (ETB)', value: balance.toStringAsFixed(2), large: true, centered: true),
      const SizedBox(height: 16),
      const Row(children: [
        Expanded(child: _BalanceLine(label: 'Endekise (ETB)', value: '0.00')),
        SizedBox(width: 16),
        Expanded(child: _BalanceLine(label: 'Reward (ETB)', value: '0.00')),
      ]),
    ]);
  }
}

class _BalanceLine extends StatefulWidget {
  final String label; final String value; final bool large; final bool centered;
  const _BalanceLine({required this.label, required this.value, this.large = false, this.centered = false});
  @override
  State<_BalanceLine> createState() => _BalanceLineState();
}

class _BalanceLineState extends State<_BalanceLine> {
  bool _show = false;
  @override
  Widget build(BuildContext context) {
    final cross = widget.centered ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final main = widget.centered ? MainAxisAlignment.center : MainAxisAlignment.start;
    return Column(crossAxisAlignment: cross, children: [
      Row(mainAxisSize: MainAxisSize.min, mainAxisAlignment: main, children: [
        Text(widget.label, style: TextStyle(color: AppTheme.cardWhite.withValues(alpha: 0.92), fontSize: widget.large ? 15 : 13)),
        const SizedBox(width: 6),
        GestureDetector(onTap: () => setState(() => _show = !_show),
          child: Icon(_show ? Icons.visibility : Icons.visibility_off, color: AppTheme.cardWhite.withValues(alpha: 0.85), size: widget.large ? 18 : 15)),
      ]),
      SizedBox(height: widget.large ? 8 : 4),
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: Text(_show ? widget.value : '******', key: ValueKey(_show),
          style: TextStyle(color: AppTheme.cardWhite, fontWeight: FontWeight.w700, fontSize: widget.large ? 30 : 16, letterSpacing: _show ? 0.5 : 4)),
      ),
    ]);
  }
}