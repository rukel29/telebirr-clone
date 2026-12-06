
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

    _check = Tween<double>(begin: 0.3, end: 1).animate(
      CurvedAnimation(
        parent: _c,
        curve: const Interval(0, 0.45,
            curve: Curves.elasticOut),
      ),
    );

    _g1 = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _c,
        curve: const Interval(0.30, 0.60,
            curve: Curves.easeOut),
      ),
    );

    _g2 = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _c,
        curve: const Interval(0.50, 0.80,
            curve: Curves.easeOut),
      ),
    );

    _g3 = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _c,
        curve: const Interval(0.70, 1.00,
            curve: Curves.easeOut),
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
    return SizedBox(
      height: 60,
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: AppTheme.textGrey,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppTheme.textDark,
                fontSize: 14,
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
              return Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.center,
                  child: SizedBox(
                    width: 690,
                    height: 1600,
                    child: Stack(
                      children: [

                        // Download
                        Positioned(
                          left: 15,
                          top: 65,
                          width: 220,
                          height: 65,
                          child: TextButton.icon(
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
                        ),

                        // Share
                        Positioned(
                          right: 15,
                          top: 65,
                          width: 140,
                          height: 65,
                          child: TextButton.icon(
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
                        ),

                        // Success
                        Positioned(
                          top: 180,
                          left: 195,
                          width: 300,
                          height: 150,
                          child: FadeTransition(
                            opacity: _g1,
                            child: Column(
                              children: [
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
                                const SizedBox(height: 12),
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
                        ),
                                                
                        // Amount
                        Positioned(
                          top: 465,
                          left: 130,
                          width: 430,
                          height: 85,
                          child: FadeTransition(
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
                        ),

                        // Divider
                        const Positioned(
                          top: 625,
                          left: 48,
                          right: 48,
                          child: Divider(
                            height: 1,
                            thickness: 1,
                            color: AppTheme.divider,
                          ),
                        ),

                        // Transaction details
                        Positioned(
                          top: 640,
                          left: 48,
                          right: 48,
                          child: FadeTransition(
                            opacity: _g2,
                            child: Column(
                              children: [
                                _row('Transaction Time:', _date),
                                _row('Transaction Type:', widget.type),
                                _row('Transaction To:', widget.to),
                                _row('Transaction Number:', widget.reference),
                                _row(
                                  'Service Fee:',
                                  '-${_formatAmount(_serviceFee)} ETB',
                                ),
                              ],
                            ),
                          ),
                        ),

                        // QR label
                        const Positioned(
                          top: 960,
                          right: 48,
                          width: 170,
                          height: 60,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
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

                        // Advertisement
                        Positioned(
                          top: 1040,
                          left: 10,
                          right: 10,
                          height: 210,
                          child: FadeTransition(
                            opacity: _g3,
                            child: const AutoPromoCarousel(
                              height: 180,
                            ),
                          ),
                        ),

                        // Finished button
                        Positioned(
                          top: 1400,
                          left: 40,
                          width: 610,
                          height: 110,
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
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
