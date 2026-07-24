import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_bar.dart';
import '../widgets/wave_background.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phone = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _phone.dispose();
    super.dispose();
  }

  void _next() {
    final v = _phone.text.trim();
    if (v.length < 9) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Enter a valid mobile number'),
        backgroundColor: AppTheme.errorRed,
        behavior: SnackBarBehavior.floating,
      ));
      return;
    }
    setState(() => _loading = true);
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      setState(() => _loading = false);
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.creamBg,
      body: Stack(
        children: [
          const WaveBackground(color: AppTheme.brandGreen, opacity: 0.06, count: 6),
          SafeArea(
            child: Column(
              children: [
                const BrandBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        const Align(
                          alignment: Alignment.centerRight,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('English', style: TextStyle(color: AppTheme.textDark, fontWeight: FontWeight.w600, fontSize: 14)),
                              Icon(Icons.arrow_drop_down, color: AppTheme.textDark),
                            ],
                          ),
                        ),
                        const SizedBox(height: 60),
                        const Text('Welcome to telebirr SuperApp!', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.textBlue, fontSize: 22, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 10),
                        const Text('All-in-One', style: TextStyle(color: AppTheme.textBlue, fontSize: 18, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 22),
                        const Text('Login', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                        Container(width: 56, height: 3, margin: const EdgeInsets.only(top: 6), color: AppTheme.brandGreen),
                        const SizedBox(height: 36),
                        const Align(alignment: Alignment.centerLeft, child: Text('Mobile Number', style: TextStyle(color: AppTheme.textGrey, fontSize: 13))),
                        const SizedBox(height: 8),
                        Container(
                          decoration: BoxDecoration(color: const Color(0xFFEFEFEF), borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Row(
                            children: [
                              const Text('+251', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.textDark)),
                              const SizedBox(width: 10),
                              Expanded(
                                child: TextField(
                                  controller: _phone,
                                  keyboardType: TextInputType.phone,
                                  style: const TextStyle(fontSize: 16, color: AppTheme.textDark),
                                  decoration: const InputDecoration(border: InputBorder.none, hintText: '9XXXXXXXX', hintStyle: TextStyle(color: AppTheme.textGrey)),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: ElevatedButton(
                            onPressed: _loading ? null : _next,
                            child: _loading
                                ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                : const Text('Next', style: TextStyle(fontSize: 17)),
                          ),
                        ),
                        const SizedBox(height: 22),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Don't have an account?  ", style: TextStyle(color: AppTheme.textGrey, fontSize: 13)),
                            GestureDetector(onTap: () {}, child: const Text('Create New Account', style: TextStyle(color: AppTheme.brandGreen, fontWeight: FontWeight.w600, fontSize: 13))),
                          ],
                        ),
                        const SizedBox(height: 26),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            GestureDetector(onTap: () {}, child: const Text('teleHub', style: TextStyle(color: AppTheme.brandGreen, fontWeight: FontWeight.w600))),
                            GestureDetector(onTap: () {}, child: const Text('Help', style: TextStyle(color: AppTheme.brandGreen, fontWeight: FontWeight.w600))),
                          ],
                        ),
                        const SizedBox(height: 40),
                        const Text('Terms and Conditions', style: TextStyle(color: AppTheme.brandGreen, fontSize: 13)),
                        const SizedBox(height: 8),
                        Text('@2026 Ethio telecom. All rights reserved 1.2.9 version', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.textGrey.withValues(alpha: 0.8), fontSize: 11)),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}