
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
    required double scale,
  }) {
    return SizedBox(
      height: 28 * scale,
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
                fontSize: 18 * scale,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          SizedBox(width: 8 * scale),
          Expanded(
            flex: 5,
            child: Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: AppTheme.textDark,
                fontSize: 18 * scale,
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

              // Reference image width: 690px
              final scale = width / 690;

              return Column(
                children: [

                  // Download and Share
                  SizedBox(height: 78 * scale),

                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 22 * scale,
                    ),
                    child: SizedBox(
                      height: 34 * scale,
                      child: Row(
                        children: [
                          SizedBox(
                            width: 162 * scale,
                            child: TextButton.icon(
                              onPressed: () =>
                                  _toast('Demo receipt'),
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                alignment: Alignment.centerLeft,
                              ),
                              icon: Icon(
                                Icons.download_outlined,
                                color: AppTheme.brandGreen,
                                size: 25 * scale,
                              ),
                              label: Text(
                                'Download',
                                style: TextStyle(
                                  color: AppTheme.brandGreen,
                                  fontSize: 25 * scale,
                                ),
                              ),
                            ),
                          ),

                          const Spacer(),

                          SizedBox(
                            width: 110 * scale,
                            child: TextButton.icon(
                              onPressed: () =>
                                  _toast('Demo sharing'),
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                alignment: Alignment.centerRight,
                              ),
                              icon: Icon(
                                Icons.share_outlined,
                                color: AppTheme.brandGreen,
                                size: 24 * scale,
                              ),
                              label: Text(
                                'Share',
                                style: TextStyle(
                                  color: AppTheme.brandGreen,
                                  fontSize: 25 * scale,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 19 * scale),

                  // Main content
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: Column(
                        children: [

                          // Success icon and text
                          FadeTransition(
                            opacity: _g1,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ScaleTransition(
                                  scale: _check,
                                  child: Container(
                                    width: 90 * scale,
                                    height: 90 * scale,
                                    decoration: const BoxDecoration(
                                      color: AppTheme.brandGreen,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 54 * scale,
                                    ),
                                  ),
                                ),

                                SizedBox(height: 10 * scale),

                                Text(
                                  'Successful',
                                  style: TextStyle(
                                    color: AppTheme.brandGreen,
                                    fontSize: 25 * scale,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Gap before amount
                          SizedBox(height: 172 * scale),

                          // Amount
                          FadeTransition(
                            opacity: _g1,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Row(
                                crossAxisAlignment:
                                    CrossAxisAlignment.baseline,
                                textBaseline:
                                    TextBaseline.alphabetic,
                                children: [
                                  Text(
                                    '-${_formatAmount(_totalDeducted)}',
                                    style: TextStyle(
                                      fontSize: 54 * scale,
                                      fontWeight: FontWeight.w400,
                                      color: AppTheme.textDark,
                                    ),
                                  ),
                                  SizedBox(width: 8 * scale),
                                  Text(
                                    '(ETB)',
                                    style: TextStyle(
                                      fontSize: 20 * scale,
                                      color: AppTheme.textGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Gap before transaction details
                          SizedBox(height: 118 * scale),

                          // Transaction details
                          FadeTransition(
                            opacity: _g2,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 54 * scale,
                              ),
                              child: Column(
                                children: [
                                  const Divider(
                                    height: 1,
                                    thickness: 1,
                                    color: AppTheme.divider,
                                  ),

                                  SizedBox(height: 20 * scale),

                                  _row(
                                    'Transaction Time:',
                                    _date,
                                    scale: scale,
                                  ),

                                  SizedBox(height: 34 * scale),

                                  _row(
                                    'Transaction Type:',
                                    widget.type,
                                    scale: scale,
                                  ),

                                  SizedBox(height: 34 * scale),

                                  _row(
                                    'Transaction To:',
                                    widget.to,
                                    scale: scale,
                                  ),

                                  SizedBox(height: 34 * scale),

                                  _row(
                                    'Transaction Number:',
                                    widget.reference,
                                    scale: scale,
                                  ),

                                  SizedBox(height: 34 * scale),

                                  _row(
                                    'Service Fee:',
                                    '-${_formatAmount(_serviceFee)} ETB',
                                    scale: scale,
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // QR Code
                          SizedBox(height: 31 * scale),

                          Padding(
                            padding: EdgeInsets.only(
                              right: 52 * scale,
                            ),
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.qr_code,
                                    color: AppTheme.brandGreen,
                                    size: 40 * scale,
                                  ),
                                  SizedBox(width: 8 * scale),
                                  Text(
                                    'QR Code',
                                    style: TextStyle(
                                      color: AppTheme.brandGreen,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 24 * scale,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Gap before advertisement
                          SizedBox(height: 41 * scale),

                          // Advertisement
                          FadeTransition(
                            opacity: _g3,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 4 * scale,
                              ),
                              child: SizedBox(
                                width: double.infinity,
                                child: AutoPromoCarousel(
                                  height: 202 * scale,
                                ),
                              ),
                            ),
                          ),

                          // Gap before button
                          SizedBox(height: 117 * scale),

                          // Finished button
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: 61 * scale,
                    ),
                    child: SizedBox(
                      width: 317 * scale,
                      height: 74 * scale,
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
                                BorderRadius.circular(8 * scale),
                          ),
                        ),
                        child: Text(
                          'Finished',
                          style: TextStyle(
                            fontSize: 28 * scale,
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
