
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

  Widget _row(
    String label,
    String value, {
    required double height,
    required double fontSize,
  }) {
    return SizedBox(
      height: height,
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppTheme.textGrey,
                fontSize: fontSize,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 5,
            child: Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: AppTheme.textDark,
                fontSize: fontSize,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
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
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final height = constraints.maxHeight;

              final compact = height < 700;

              final rowHeight = compact ? 39.0 : 48.0;
              final detailFont = compact ? 12.0 : 14.0;
              final bannerHeight =
                  (width - 36) / 3.38;

              final buttonWidth =
                  (width * 0.78).clamp(0.0, 610.0);

              return Column(
                children: [

                  // Download and Share
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    child: SizedBox(
                      height: 48,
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
                  ),

                  // Main content
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                      ),
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [

                          // Success
                          FadeTransition(
                            opacity: _g1,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const SizedBox(height: 8),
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
                                const SizedBox(height: 14),
                                const Text(
                                  'Successful',
                                  style: TextStyle(
                                    color: AppTheme.brandGreen,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Amount
                          FadeTransition(
                            opacity: _g1,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                crossAxisAlignment:
                                    CrossAxisAlignment.baseline,
                                textBaseline:
                                    TextBaseline.alphabetic,
                                children: [
                                  Text(
                                    '-${_formatAmount(_totalDeducted)}',
                                    style: const TextStyle(
                                      fontSize: 40,
                                      fontWeight: FontWeight.w500,
                                      color: AppTheme.textDark,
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
                          ),

                          // Demo label
                          const Text(
                            'DEMO • NOT A REAL TRANSACTION',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.8,
                            ),
                          ),

                          // Transaction details
                          FadeTransition(
                            opacity: _g2,
                            child: Column(
                              children: [
                                const Divider(
                                  height: 1,
                                  thickness: 1,
                                  color: AppTheme.divider,
                                ),
                                SizedBox(height: compact ? 4 : 8),
                                _row(
                                  'Transaction Time:',
                                  _date,
                                  height: rowHeight,
                                  fontSize: detailFont,
                                ),
                                _row(
                                  'Transaction Type:',
                                  widget.type,
                                  height: rowHeight,
                                  fontSize: detailFont,
                                ),
                                _row(
                                  'Transaction To:',
                                  widget.to,
                                  height: rowHeight,
                                  fontSize: detailFont,
                                ),
                                _row(
                                  'Transaction Number:',
                                  widget.reference,
                                  height: rowHeight,
                                  fontSize: detailFont,
                                ),
                                _row(
                                  'Service Fee:',
                                  '-${_formatAmount(_serviceFee)} ETB',
                                  height: rowHeight,
                                  fontSize: detailFont,
                                ),
                              ],
                            ),
                          ),

                          // QR Code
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
                                  'QR Code',
                                  style: TextStyle(
                                    color: AppTheme.brandGreen,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Advertisement and indicators
                          FadeTransition(
                            opacity: _g3,
                            child: SizedBox(
                              width: double.infinity,
                              child: AutoPromoCarousel(
                                height: bannerHeight,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Finished button
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 10,
                      bottom: 20,
                    ),
                    child: SizedBox(
                      width: buttonWidth,
                      height: 60,
                      child: ElevatedButton(
                        onPressed:
                            _exiting ? null : _finish,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              AppTheme.brandGreen,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.zero,
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Finished',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
