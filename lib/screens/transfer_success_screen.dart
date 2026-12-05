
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
  late final Animation<double> _check;
  late final Animation<double> _g1;
  late final Animation<double> _g2;
  late final Animation<double> _g3;

  bool _exiting = false;

  // Original Service Fee calculation preserved.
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

  double get _totalDeducted =>
      widget.amount + _serviceFee;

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

    _check = Tween<double>(
      begin: 0.3,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _c,
        curve: const Interval(
          0,
          0.45,
          curve: Curves.elasticOut,
        ),
      ),
    );

    _g1 = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _c,
        curve: const Interval(
          0.30,
          0.60,
          curve: Curves.easeOut,
        ),
      ),
    );

    _g2 = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _c,
        curve: const Interval(
          0.50,
          0.80,
          curve: Curves.easeOut,
        ),
      ),
    );

    _g3 = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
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

  void _toast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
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
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 5,
          child: Text(
            label,
            style: const TextStyle(
              color: AppTheme.textGrey,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Expanded(
          flex: 5,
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
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppTheme.cardWhite,

      body: AnimatedOpacity(
        opacity: _exiting ? 0 : 1,
        duration: const Duration(milliseconds: 240),

        child: SafeArea(
          child: Column(
            children: [

              // Top Download and Share
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    TextButton.icon(
                      onPressed: () =>
                          _toast('Demo receipt'),
                      icon: const Icon(
                        Icons.download_outlined,
                        color: AppTheme.brandGreen,
                        size: 23,
                      ),
                      label: const Text(
                        'Download',
                        style: TextStyle(
                          color: AppTheme.brandGreen,
                          fontSize: 16,
                        ),
                      ),
                    ),

                    const Spacer(),

                    TextButton.icon(
                      onPressed: () =>
                          _toast('Demo sharing'),
                      icon: const Icon(
                        Icons.share_outlined,
                        color: AppTheme.brandGreen,
                        size: 22,
                      ),
                      label: const Text(
                        'Share',
                        style: TextStyle(
                          color: AppTheme.brandGreen,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Main content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                  ),
                  child: Column(
                    children: [

                      const SizedBox(height: 8),

                      // Clear demo identification
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade50,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: Colors.orange.shade300,
                          ),
                        ),
                        child: const Text(
                          'DEMO - NOT A REAL TRANSACTION',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.deepOrange,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Success Icon
                      ScaleTransition(
                        scale: _check,
                        child: Container(
                          width: 90,
                          height: 90,
                          decoration: const BoxDecoration(
                            color: AppTheme.brandGreen,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 54,
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Successful
                      FadeTransition(
                        opacity: _g1,
                        child: const Text(
                          'Successful',
                          style: TextStyle(
                            color: AppTheme.brandGreen,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.095,
                      ),

                      // Amount
                      FadeTransition(
                        opacity: _g1,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment:
                              CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Flexible(
                              child: Text(
                                '-${_formatAmount(_totalDeducted)}',
                                style: const TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.w500,
                                  color: AppTheme.textDark,
                                ),
                              ),
                            ),

                            const SizedBox(width: 8),

                            const Text(
                              '(ETB)',
                              style: TextStyle(
                                fontSize: 15,
                                color: AppTheme.textGrey,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.085,
                      ),

                      // Divider
                      const Divider(
                        height: 1,
                        thickness: 1,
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

                            const SizedBox(height: 20),

                            _row(
                              'Transaction Type:',
                              widget.type,
                            ),

                            const SizedBox(height: 20),

                            _row(
                              'Transaction To:',
                              widget.to,
                            ),

                            const SizedBox(height: 20),

                            _row(
                              'Transaction Number:',
                              widget.reference,
                            ),

                            const SizedBox(height: 20),

                            _row(
                              'Service Fee:',
                              '-${_formatAmount(_serviceFee)} ETB',
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      // QR Code label for demo
                      const Align(
                        alignment: Alignment.centerRight,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.qr_code,
                              color: AppTheme.brandGreen,
                              size: 25,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Demo QR Code',
                              style: TextStyle(
                                color: AppTheme.brandGreen,
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Promotional Banner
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
                  8,
                  20,
                  16,
                ),
                child: Center(
                  child: SizedBox(
                    width: screenWidth * 0.45 > 305
                        ? 305
                        : screenWidth * 0.45,
                    height: 64,
                    child: ElevatedButton(
                      onPressed: _exiting ? null : _finish,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.brandGreen,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.zero,
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),

                      child: const Text(
                        'Finished',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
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
