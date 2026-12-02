import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/auto_promo_carousel.dart';

class TransferSuccessScreen extends StatefulWidget {
  final double amount;
  final String to;
  final String type;
  final DateTime time;
  final String reference;
  const TransferSuccessScreen({super.key, required this.amount, required this.to, required this.type, required this.time, required this.reference});
  @override
  State<TransferSuccessScreen> createState() => _TransferSuccessScreenState();
}

class _TransferSuccessScreenState extends State<TransferSuccessScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _check, _g1, _g2, _g3;
  bool _exiting = false;

  String get _date {
    String two(int n) => n.toString().padLeft(2, '0');
    final d = widget.time;
    return '${d.year}/${two(d.month)}/${two(d.day)} ${two(d.hour)}:${two(d.minute)}:${two(d.second)}';
  }

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 950));
    _check = Tween<double>(begin: 0.3, end: 1).animate(CurvedAnimation(parent: _c, curve: const Interval(0, 0.45, curve: Curves.elasticOut)));
    _g1 = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _c, curve: const Interval(0.30, 0.60, curve: Curves.easeOut)));
    _g2 = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _c, curve: const Interval(0.50, 0.80, curve: Curves.easeOut)));
    _g3 = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _c, curve: const Interval(0.70, 1.00, curve: Curves.easeOut)));
    _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _finish() {
    setState(() => _exiting = true);
    Future.delayed(const Duration(milliseconds: 260), () {
      if (mounted) Navigator.of(context).popUntil((route) => route.isFirst);
    });
  }

  void _toast(String m) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m), backgroundColor: AppTheme.brandGreen, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))));

  Widget _row(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: AppTheme.textGrey, fontSize: 14)),
        Flexible(child: Text(value, textAlign: TextAlign.right, style: const TextStyle(color: AppTheme.textDark, fontSize: 14, fontWeight: FontWeight.w500))),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.cardWhite,
      body: AnimatedOpacity(
        opacity: _exiting ? 0 : 1,
        duration: const Duration(milliseconds: 240),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  children: [
                    TextButton.icon(onPressed: () => _toast('Receipt saved (demo)'), icon: const Icon(Icons.download, color: AppTheme.brandGreen, size: 20), label: const Text('Download', style: TextStyle(color: AppTheme.brandGreen, fontWeight: FontWeight.w600))),
                    const Spacer(),
                    TextButton.icon(onPressed: () => _toast('Share sheet (demo)'), icon: const Icon(Icons.share, color: AppTheme.brandGreen, size: 20), label: const Text('Share', style: TextStyle(color: AppTheme.brandGreen, fontWeight: FontWeight.w600))),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 24),
                      ScaleTransition(scale: _check, child: Container(width: 68, height: 68, decoration: const BoxDecoration(color: AppTheme.brandGreen, shape: BoxShape.circle), child: const Icon(Icons.check, color: Colors.white, size: 40))),
                      const SizedBox(height: 12),
                      FadeTransition(opacity: _g1, child: const Text('Successful', style: TextStyle(color: AppTheme.brandGreen, fontSize: 18, fontWeight: FontWeight.w600))),
                      const SizedBox(height: 40),
                      FadeTransition(
                        opacity: _g1,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
  '-${widget.amount.toStringAsFixed(2).replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => ',',
  )}',style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                            const SizedBox(width: 8),
                            const Text('(ETB)', style: TextStyle(fontSize: 16, color: AppTheme.textGrey)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 34),
                      const Divider(height: 1, color: AppTheme.divider),
                      const SizedBox(height: 18),
                      FadeTransition(
                        opacity: _g2,
                        child: Column(
                          children: [
                            _row('Transaction Time:', _date),
                            const SizedBox(height: 18),
                            _row('Transaction Type:', widget.type),
                            const SizedBox(height: 18),
                            _row('Transaction To:', widget.to),
                            const SizedBox(height: 18),
                            _row('Transaction Number:', widget.reference),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Align(
                        alignment: Alignment.centerRight,
                        child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.qr_code, color: AppTheme.brandGreen, size: 22), SizedBox(width: 6), Text('QR Code', style: TextStyle(color: AppTheme.brandGreen, fontWeight: FontWeight.w700, fontSize: 14))]),
                      ),
                      const SizedBox(height: 24),
                      FadeTransition(opacity: _g3, child: const AutoPromoCarousel()),
                      const SizedBox(height: 28),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppTheme.brandGreen), onPressed: _exiting ? null : _finish, child: const Text('Finished', style: TextStyle(fontSize: 16))),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
