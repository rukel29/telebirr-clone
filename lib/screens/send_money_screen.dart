import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../services/mock_service.dart';
import '../widgets/auto_promo_carousel.dart';
import 'transfer_success_screen.dart';

void _toast(BuildContext context, String m, {bool err = false}) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(m),
    backgroundColor: err ? AppTheme.errorRed : AppTheme.brandGreen,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  ));
}

class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({super.key});
  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen> {
  int _step = 0; // 0 options, 1 recipient, 2 details, 3 amount
  final _phone = TextEditingController();
  final _name = TextEditingController();
  final _message = TextEditingController();
  final _amount = TextEditingController();

  @override
  void dispose() {
    _phone.dispose();
    _name.dispose();
    _message.dispose();
    _amount.dispose();
    super.dispose();
  }

  bool get _phoneValid => _phone.text.trim().length >= 9;

  Widget _iconBox(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(border: Border.all(color: AppTheme.brandGreen), borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, color: AppTheme.brandGreen, size: 18),
      ),
    );
  }

  Widget _optionCard(IconData icon, String title, String subtitle, Color color, VoidCallback onTap) {
    return Material(
      color: AppTheme.cardWhite,
      borderRadius: BorderRadius.circular(16),
      elevation: 1.5,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(width: 52, height: 52, decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(14)), child: Icon(icon, color: color, size: 28)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                    const SizedBox(height: 4),
                    Text(subtitle, style: const TextStyle(fontSize: 12, color: AppTheme.textGrey)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppTheme.textGrey),
            ],
          ),
        ),
      ),
    );
  }

  Widget _options() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 4),
        const Text('Choose recipient type', style: TextStyle(fontSize: 15, color: AppTheme.textGrey)),
        const SizedBox(height: 20),
        _optionCard(Icons.person, 'To Individual', 'Send money to a person', AppTheme.brandGreen, () => setState(() => _step = 1)),
        const SizedBox(height: 14),
        _optionCard(Icons.groups, 'To Group', 'Send money to a group', AppTheme.actionBlue, () => _toast(context, 'Group transfer coming soon')),
      ],
    );
  }

  Widget _recipient() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AutoPromoCarousel(),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: AppTheme.cardWhite, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Please Enter Mobile Number', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.textDark)),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(border: Border.all(color: AppTheme.brandGreen, width: 1.5), borderRadius: BorderRadius.circular(10)),
                  child: Row(
                    children: [
                      const Text('+251', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppTheme.textDark)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _phone,
                          keyboardType: TextInputType.phone,
                          onChanged: (_) => setState(() {}),
                          decoration: const InputDecoration(border: InputBorder.none, hintText: ''),
                        ),
                      ),
                      _iconBox(Icons.qr_code_scanner, () => _toast(context, 'Scan QR (demo)')),
                      const SizedBox(width: 8),
                      _iconBox(Icons.perm_contact_calendar, () => _toast(context, 'Contacts (demo)')),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: _phoneValid ? AppTheme.actionBlue : AppTheme.actionBlue.withValues(alpha: 0.35)),
                    onPressed: _phoneValid ? () => setState(() => _step = 2) : null,
                    child: const Text('Next', style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
          const Padding(padding: EdgeInsets.fromLTRB(4, 22, 0, 12), child: Text('Recent', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppTheme.textDark))),
          const SizedBox(height: 30),
          Center(
            child: Column(
              children: [
                SizedBox(
                  width: 84,
                  height: 84,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(width: 72, height: 72, decoration: BoxDecoration(color: AppTheme.brandGreen, borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.check, color: Colors.white, size: 40)),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(color: AppTheme.accentOrange, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                          child: const Icon(Icons.sentiment_dissatisfied, color: Colors.white, size: 18),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Text('No recent receiver', style: TextStyle(color: AppTheme.textGrey)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _details() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppTheme.brandGreenLight, borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Recipient', style: TextStyle(fontSize: 12, color: AppTheme.brandGreenDark)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(child: Text('+251 ${_phone.text.trim()}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textDark))),
                    IconButton(icon: const Icon(Icons.edit, size: 18, color: AppTheme.brandGreenDark), onPressed: () => setState(() => _step = 1)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Name', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textDark)),
          const SizedBox(height: 8),
          TextField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(hintText: 'Enter recipient name', prefixIcon: Icon(Icons.person_outline, color: AppTheme.brandGreen)),
          ),
          const SizedBox(height: 20),
          const Text('Message (Optional)', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textDark)),
          const SizedBox(height: 8),
          TextField(controller: _message, maxLines: 2, decoration: const InputDecoration(hintText: 'Add a message...', prefixIcon: Icon(Icons.note_outlined, color: AppTheme.brandGreen))),
          const SizedBox(height: 28),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: _name.text.trim().isEmpty ? null : () => setState(() => _step = 3),
              child: const Text('Continue', style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _amountStep(double balance) {
    final chips = <Widget>[
      for (final a in [50, 100, 200, 500, 1000])
        GestureDetector(
          onTap: () => setState(() => _amount.text = a.toString()),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(border: Border.all(color: AppTheme.brandGreen), borderRadius: BorderRadius.circular(20)),
            child: Text('ETB $a', style: const TextStyle(fontSize: 12, color: AppTheme.brandGreen, fontWeight: FontWeight.w600)),
          ),
        ),
    ];
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppTheme.brandGreenLight, borderRadius: BorderRadius.circular(12)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('To', style: TextStyle(fontSize: 12, color: AppTheme.brandGreenDark)),
                    const SizedBox(height: 4),
                    Text(_name.text.trim().isEmpty ? '+251 ${_phone.text.trim()}' : _name.text.trim(), style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text('Balance', style: TextStyle(fontSize: 12, color: AppTheme.brandGreenDark)),
                    const SizedBox(height: 4),
                    Text('ETB ${balance.toStringAsFixed(2)}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.brandGreenDark)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 36),
          const Center(child: Text('Enter Amount', style: TextStyle(fontSize: 14, color: AppTheme.textGrey))),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              const Text('ETB', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
              const SizedBox(width: 8),
              SizedBox(
                width: 200,
                child: TextField(
                  controller: _amount,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w800, color: AppTheme.textDark),
                  decoration: const InputDecoration(border: InputBorder.none, hintText: '0', hintStyle: TextStyle(fontSize: 40, fontWeight: FontWeight.w800, color: AppTheme.divider)),
                ),
              ),
            ],
          ),
          Center(child: Container(width: 120, height: 3, color: AppTheme.brandGreen)),
          const SizedBox(height: 24),
          Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center, children: chips),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: () {
                final v = double.tryParse(_amount.text.trim()) ?? 0;
                if (v <= 0) {
                  _toast(context, 'Enter a valid amount', err: true);
                  return;
                }
                if (v > balance) {
                  _toast(context, 'Insufficient balance', err: true);
                  return;
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PasscodeScreen(amount: v, phone: _phone.text.trim(), name: _name.text.trim(), type: 'Transfer Money'),
                  ),
                );
              },
              child: const Text('Continue', style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = Provider.of<MockService>(context);
    String title;
    switch (_step) {
      case 0:
        title = 'Send Money';
        break;
      case 1:
        title = 'Send Money to Individual';
        break;
      case 2:
        title = 'Transfer Details';
        break;
      default:
        title = 'Enter Amount';
    }
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: Text(title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (_step == 0) {
              Navigator.pop(context);
            } else {
              setState(() => _step--);
            }
          },
        ),
      ),
      body: _step == 0
          ? _options()
          : _step == 1
              ? _recipient()
              : _step == 2
                  ? _details()
                  : _amountStep(service.user.balance),
    );
  }
}

class PasscodeScreen extends StatefulWidget {
  final double amount;
  final String phone;
  final String name;
  final String type;
  const PasscodeScreen({super.key, required this.amount, required this.phone, required this.name, required this.type});
  @override
  State<PasscodeScreen> createState() => _PasscodeScreenState();
}

class _PasscodeScreenState extends State<PasscodeScreen> with SingleTickerProviderStateMixin {
  final List<String> _digits = [];
  bool _busy = false;
  late final AnimationController _shake;
  late final Animation<double> _shakeAnim;

  @override
  void initState() {
    super.initState();
    _shake = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _shakeAnim = TweenSequence<double>([
      TweenSequenceItem<double>(tween: Tween<double>(begin: 0, end: -12), weight: 1),
      TweenSequenceItem<double>(tween: Tween<double>(begin: -12, end: 12), weight: 1),
      TweenSequenceItem<double>(tween: Tween<double>(begin: 12, end: -6), weight: 1),
      TweenSequenceItem<double>(tween: Tween<double>(begin: -6, end: 0), weight: 1),
    ]).animate(_shake);
  }

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  void _tap(String d) {
    if (_busy || _digits.length >= 6) return;
    setState(() => _digits.add(d));
    if (_digits.length == 6) {
      _busy = true;
      Future.delayed(const Duration(milliseconds: 200), _verify);
    }
  }

  void _back() {
    if (_busy || _digits.isEmpty) return;
    setState(() => _digits.removeLast());
  }

  void _verify() {
    final entered = _digits.join();
    final service = Provider.of<MockService>(context, listen: false);
    final tx = service.sendMoney(widget.phone, widget.amount, entered, name: widget.name);
    if (tx != null) {
      final to = widget.name.trim().isEmpty ? widget.phone : widget.name.trim();
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => TransferSuccessScreen(amount: widget.amount, to: to, type: widget.type, time: tx.date, reference: tx.reference ?? '')),
      );
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    _shake.forward(from: 0);
    Future.delayed(const Duration(milliseconds: 450), () {
      if (!mounted) return;
      setState(() => _digits.clear());
      _busy = false;
      messenger.showSnackBar(SnackBar(
        content: const Text('Incorrect passcode. Try again.'),
        backgroundColor: AppTheme.errorRed,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ));
    });
  }

  Widget _num(String d) {
    return Center(
      child: Material(
        color: AppTheme.cardWhite,
        shape: const CircleBorder(),
        elevation: 1,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () => _tap(d),
          child: SizedBox(width: 72, height: 72, child: Center(child: Text(d, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w600, color: AppTheme.textDark)))),
        ),
      ),
    );
  }

  Widget _special(IconData icon, VoidCallback onTap) {
    return Center(
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(customBorder: const CircleBorder(), onTap: onTap, child: SizedBox(width: 72, height: 72, child: Icon(icon, size: 30, color: AppTheme.textDark))),
      ),
    );
  }

  Widget _key(int index) {
    if (index == 9) return _special(Icons.fingerprint, () => _toast(context, 'Biometric not available (demo)'));
    if (index == 11) return _special(Icons.backspace_outlined, _back);
    final digit = index == 10 ? '0' : '${index + 1}';
    return _num(digit);
  }

  @override
  Widget build(BuildContext context) {
    final to = widget.name.trim().isEmpty ? '+251 ${widget.phone}' : widget.name.trim();
    return Scaffold(
      backgroundColor: AppTheme.cardWhite,
      appBar: AppBar(
        backgroundColor: AppTheme.cardWhite,
        elevation: 0,
        title: const SizedBox.shrink(),
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: AppTheme.textDark), onPressed: () => Navigator.pop(context)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 24),
              Container(width: 64, height: 64, decoration: const BoxDecoration(color: AppTheme.brandGreenLight, shape: BoxShape.circle), child: const Icon(Icons.lock_outline, color: AppTheme.brandGreen, size: 32)),
              const SizedBox(height: 18),
              const Text('Enter Passcode', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
              const SizedBox(height: 6),
              Text('Confirm ETB ${widget.amount.toStringAsFixed(2)} to $to', textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, color: AppTheme.textGrey)),
              const SizedBox(height: 28),
              AnimatedBuilder(
                animation: _shakeAnim,
                builder: (_, __) => Transform.translate(
                  offset: Offset(_shakeAnim.value, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(6, (i) {
                      final filled = i < _digits.length;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        width: filled ? 16 : 14,
                        height: filled ? 16 : 14,
                        decoration: BoxDecoration(
                          color: filled ? AppTheme.brandGreen : Colors.transparent,
                          shape: BoxShape.circle,
                          border: Border.all(color: filled ? AppTheme.brandGreen : AppTheme.textGrey, width: 2),
                        ),
                      );
                    }),
                  ),
                ),
              ),
              const SizedBox(height: 36),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 24, mainAxisSpacing: 16, childAspectRatio: 1.8),
                itemCount: 12,
                itemBuilder: (_, i) => _key(i),
              ),
              const SizedBox(height: 16),
              TextButton(onPressed: () => _toast(context, 'Reset passcode (demo)'), child: const Text('Forgot Passcode?', style: TextStyle(color: AppTheme.brandGreen, fontWeight: FontWeight.w600))),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}