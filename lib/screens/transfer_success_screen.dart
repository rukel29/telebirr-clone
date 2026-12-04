
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/auto_promo_carousel.dart';

class TransferSuccessScreen extends StatefulWidget {
  final double amount;
  final String to;
  final String type;
  final DateTime time;
  final String reference;

  const TransferSuccessScreen({
    super.key,
    required this.amount,
    required this.to,
    required this.type,
    required this.time,
    required this.reference,
  });

  @override
  State<TransferSuccessScreen> createState() =>
      _TransferSuccessScreenState();
}

class _TransferSuccessScreenState
    extends State<TransferSuccessScreen>
    with SingleTickerProviderStateMixin {

  late final AnimationController _c;
  late final Animation<double> _check, _g1, _g2, _g3;

  bool _exiting = false;

  // Service Fee calculation
  double get _serviceFee {
    final amount = widget.amount;

    if (amount <= 0) return 0;
    if (amount <= 100) return 1;
    if (amount <= 500) return 2;
    if (amount <= 1500) return 4;
    if (amount <= 5000) return 6;
    if (amount <= 75000) return 8;

    return 0;
  }

  // Total amount including service fee
  double get _totalDeducted =>
      widget.amount + _serviceFee;

  // Format amount with commas
  String _formatAmount(double amount) {
    return amount.toStringAsFixed(2).replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => ',',
    );
  }

  String get _date {
    String two(int n) => n.toString().padLeft(2, '0');

    final d = widget.time;

    return '${d.year}/${two(d.month)}/${two(d.day)} '
        '${two(d.hour)}:${two(d.minute)}:${two(d.second)}';
  }

  @override
  void initState() {
    super.initState();

    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    );

    _check = Tween<double>(begin: 0.3, end: 1).animate(
      CurvedAnimation(
        parent: _c,
        curve: const Interval(
          0,
          0.45,
          curve: Curves.elasticOut,
        ),
      ),
    );

    _g1 = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _c,
        curve: const Interval(
          0.30,
          0.60,
          curve: Curves.easeOut,
        ),
      ),
    );

    _g2 = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _c,
        curve: const Interval(
          0.50,
          0.80,
          curve: Curves.easeOut,
        ),
      ),
    );

    _g3 = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _c,
        curve: const Interval(
          0.70,
          1.00,
          curve: Curves.easeOut,
        ),
      ),
    );

    _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _finish() {
    setState(() => _exiting = true);

    Future.delayed(
      const Duration(milliseconds: 260),
      () {
        if (mounted) {
          Navigator.of(context).popUntil(
            (route) => route.isFirst,
          );
        }
      },
    );
  }

  void _toast(String m) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(m),
        backgroundColor: AppTheme.brandGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.textGrey,
            fontSize: 14,
          ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(
              color: AppTheme.textDark,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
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

              // Download and Share
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                child: Row(
                  children: [
                    TextButton.icon(
                      onPressed: () =>
                          _toast('Receipt saved (demo)'),
                      icon: const Icon(
                        Icons.download_outlined,
                        color: AppTheme.brandGreen,
                        size: 22,
                      ),
                      label: const Text(
                        'Download',
                        style: TextStyle(
                          color: AppTheme.brandGreen,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: () =>
                          _toast('Share sheet (demo)'),
                      icon: const Icon(
                        Icons.share_outlined,
                        color: AppTheme.brandGreen,
                        size: 22,
                      ),
                      label: const Text(
                        'Share',
                        style: TextStyle(
                          color: AppTheme.brandGreen,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                  ),
                  child: Column(
                    children: [

                      const SizedBox(height: 18),

                      // Success Icon
                      ScaleTransition(
                        scale: _check,
                        child: Container(
                          width: 52,
                          height: 52,
                          decoration: const BoxDecoration(
                            color: AppTheme.brandGreen,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      FadeTransition(
                        opacity: _g1,
                        child: const Text(
                          'Successful',
                          style: TextStyle(
                            color: AppTheme.brandGreen,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Demo Notice - only here
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red.withValues(
                            alpha: 0.10,
                          ),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: Colors.red.withValues(
                              alpha: 0.6,
                            ),
                          ),
                        ),
                        child: const Text(
                          'DEMO – NOT A REAL TRANSACTION',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Total Deducted Amount
                      FadeTransition(
                        opacity: _g1,
                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          crossAxisAlignment:
                              CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '-${_formatAmount(_totalDeducted)}',
                              style: const TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textDark,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              '(ETB)',
                              style: TextStyle(
                                fontSize: 16,
                                color: AppTheme.textGrey,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),

                      const Divider(
                        height: 1,
                        color: AppTheme.divider,
                      ),

                      const SizedBox(height: 18),

                      // Transaction Details
                      FadeTransition(
                        opacity: _g2,
                        child: Column(
                          children: [
                            _row(
                              'Transaction Time:',
                              _date,
                            ),

                            const SizedBox(height: 16),

                            _row(
                              'Transaction Type:',
                              widget.type,
                            ),

                            const SizedBox(height: 16),

                            _row(
                              'Transaction To:',
                              widget.to,
                            ),

                            const SizedBox(height: 16),

                            _row(
                              'Transaction Number:',
                              widget.reference,
                            ),

                            const SizedBox(height: 16),

                            // Service Fee
                            _row(
                              'Service Fee:',
                              '-${_formatAmount(_serviceFee)} ETB',
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // QR Code
                      const Align(
                        alignment: Alignment.centerRight,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.qr_code,
                              color: AppTheme.brandGreen,
                              size: 22,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'QR Code',
                              style: TextStyle(
                                color: AppTheme.brandGreen,
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Promo Carousel
                      FadeTransition(
                        opacity: _g3,
                        child: const AutoPromoCarousel(),
                      ),

                      const SizedBox(height: 28),
                    ],
                  ),
                ),
              ),

              // Finished Button
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  0,
                  20,
                  20,
                ),
                child: Center(
                  child: SizedBox(
                    width: 170,
                    height: 40,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.brandGreen,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: _exiting ? null : _finish,
                      child: const Text(
                        'Finished',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
