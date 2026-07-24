import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../services/mock_service.dart';
import 'transfer_success_screen.dart';

class PayBillsScreen extends StatefulWidget {
  const PayBillsScreen({super.key});
  @override
  State<PayBillsScreen> createState() => _PayBillsScreenState();
}

class _PayBillsScreenState extends State<PayBillsScreen> {
  String? _biller;
  final _account = TextEditingController();
  final _amount = TextEditingController();
  final _pin = TextEditingController();
  bool _loading = false;
  final List<Map<String, dynamic>> _billers = [
    {'name': 'Electric (EEU)', 'icon': Icons.bolt, 'color': Colors.amber},
    {'name': 'Water (AAWSA)', 'icon': Icons.water_drop, 'color': Colors.blue},
    {'name': 'Internet', 'icon': Icons.wifi, 'color': Colors.purple},
    {'name': 'TV Subscription', 'icon': Icons.tv, 'color': Colors.red},
    {'name': 'School Fee', 'icon': Icons.school, 'color': Colors.teal},
    {'name': 'Insurance', 'icon': Icons.shield, 'color': Colors.indigo},
  ];
  @override
  void dispose() { _account.dispose(); _amount.dispose(); _pin.dispose(); super.dispose(); }

  void _pay() {
    if (_biller == null) return;
    final amount = double.tryParse(_amount.text) ?? 0;
    if (amount <= 0 || _pin.text.trim().length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Check amount and 6-digit code'), backgroundColor: AppTheme.errorRed, behavior: SnackBarBehavior.floating));
      return;
    }
    setState(() => _loading = true);
    Future.delayed(const Duration(milliseconds: 900), () {
      final service = Provider.of<MockService>(context, listen: false);
      final tx = service.payBill(_biller!, _account.text, amount, _pin.text.trim());
      if (!mounted) return;
      setState(() => _loading = false);
      if (tx == null) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Payment failed. Check details.'), backgroundColor: AppTheme.errorRed, behavior: SnackBarBehavior.floating));
        return;
      }
      Navigator.push(context, MaterialPageRoute(builder: (_) => TransferSuccessScreen(amount: amount, to: _biller!, type: 'Bill Payment', time: tx.date, reference: tx.reference ?? '')));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(title: const Text('Pay Bills')),
      body: SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Select Biller', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.textDark)),
        const SizedBox(height: 12),
        GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, childAspectRatio: 1.1, crossAxisSpacing: 12, mainAxisSpacing: 12),
          itemCount: _billers.length,
          itemBuilder: (context, index) {
            final b = _billers[index];
            final sel = _biller == b['name'];
            final c = b['color'] as Color;
            return GestureDetector(onTap: () => setState(() => _biller = b['name'] as String),
              child: Container(
                decoration: BoxDecoration(color: sel ? c.withValues(alpha: 0.15) : AppTheme.cardWhite, borderRadius: BorderRadius.circular(12), border: Border.all(color: sel ? c : AppTheme.divider, width: sel ? 2 : 1), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 6)]),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(b['icon'] as IconData, color: c, size: 28), const SizedBox(height: 6),
                  Text(b['name'] as String, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11)),
                ])));
          }),
        const SizedBox(height: 24),
        if (_biller != null) ...[
          TextField(controller: _account, decoration: const InputDecoration(labelText: 'Account Number', prefixIcon: Icon(Icons.account_circle, color: AppTheme.brandGreen))),
          const SizedBox(height: 16),
          TextField(controller: _amount, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount (ETB)', prefixIcon: Icon(Icons.attach_money, color: AppTheme.brandGreen))),
          const SizedBox(height: 16),
          TextField(controller: _pin, obscureText: true, maxLength: 6, decoration: const InputDecoration(labelText: '6-digit code', prefixIcon: Icon(Icons.lock, color: AppTheme.brandGreen), counterText: '')),
          const SizedBox(height: 28),
          SizedBox(width: double.infinity, height: 54, child: ElevatedButton(onPressed: _loading ? null : _pay,
            child: _loading ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : const Text('Pay Bill', style: TextStyle(fontSize: 16)))),
        ],
      ])),
    );
  }
}