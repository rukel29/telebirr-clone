import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../services/mock_service.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});
  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  String _filter = 'all';
  @override
  Widget build(BuildContext context) {
    final service = Provider.of<MockService>(context);
    var list = service.transactions;
    if (_filter != 'all') list = list.where((t) => t.type == _filter).toList();
    return SafeArea(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Padding(padding: EdgeInsets.all(20), child: Text('Transaction History', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textDark))),
      SingleChildScrollView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(children: [_chip('All', 'all'), _chip('Sent', 'send'), _chip('Received', 'receive'), _chip('Bills', 'bill'), _chip('Airtime', 'airtime')])),
      const SizedBox(height: 16),
      Expanded(child: list.isEmpty
          ? const Center(child: Text('No transactions found', style: TextStyle(color: AppTheme.textGrey)))
          : ListView.builder(padding: const EdgeInsets.symmetric(horizontal: 20), itemCount: list.length, itemBuilder: (context, i) {
              final tx = list[i];
              return Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppTheme.cardWhite, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8)]),
                child: Row(children: [
                  _icon(tx.type), const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(tx.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: AppTheme.textDark)),
                    Text(tx.subtitle, style: const TextStyle(fontSize: 12, color: AppTheme.textGrey)),
                  ])),
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Text('${tx.formattedAmount} ETB', style: TextStyle(fontWeight: FontWeight.w600, color: tx.isCredit ? AppTheme.brandGreen : AppTheme.errorRed)),
                    Text(tx.formattedDate, style: const TextStyle(fontSize: 11, color: AppTheme.textGrey)),
                  ]),
                ]));
            })),
    ]));
  }

  Widget _chip(String label, String value) {
    final sel = _filter == value;
    return Padding(padding: const EdgeInsets.only(right: 8), child: GestureDetector(onTap: () => setState(() => _filter = value),
      child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(color: sel ? AppTheme.brandGreen : AppTheme.cardWhite, borderRadius: BorderRadius.circular(20), border: Border.all(color: sel ? AppTheme.brandGreen : AppTheme.divider)),
        child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: sel ? Colors.white : AppTheme.textGrey)))));
  }

  Widget _icon(String type) {
    IconData icon; Color color;
    switch (type) {
      case 'send': icon = Icons.arrow_upward; color = AppTheme.errorRed; break;
      case 'receive': icon = Icons.arrow_downward; color = AppTheme.brandGreen; break;
      case 'bill': icon = Icons.receipt; color = AppTheme.accentOrange; break;
      case 'airtime': icon = Icons.phone_android; color = AppTheme.actionBlue; break;
      default: icon = Icons.account_balance; color = Colors.purple;
    }
    return Container(width: 44, height: 44, decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color, size: 22));
  }
}