import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../services/mock_service.dart';
import '../widgets/balance_card.dart';
import '../widgets/service_grid.dart';
import '../widgets/brand_bar.dart';
import '../widgets/wave_background.dart';
import '../widgets/auto_promo_carousel.dart';
import '../widgets/marquee_text.dart';
import 'transactions_screen.dart';
import 'profile_screen.dart';
import 'send_money_screen.dart';
import 'pay_bills_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = const [
      _HomeBody(),
      TransactionsScreen(),
      _AppsScreen(),
      _EngageScreen(),
      ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _screens[_index], bottomNavigationBar: _buildNav(context));
  }

  Widget _buildNav(BuildContext context) {
    const items = <_NavDef>[
      _NavDef(Icons.home_outlined, 'Home'),
      _NavDef(Icons.payments_outlined, 'Payment'),
      _NavDef(Icons.apps_outlined, 'Apps'),
      _NavDef(Icons.chat_bubble_outline, 'Engage'),
      _NavDef(Icons.person_outline, 'Account'),
    ];
    return Container(
      color: AppTheme.brandGreen,
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
      child: SizedBox(
        height: 60,
        child: Row(
          children: [
            for (int i = 0; i < items.length; i++)
              Expanded(child: _NavItem(def: items[i], active: _index == i, onTap: () => setState(() => _index = i))),
          ],
        ),
      ),
    );
  }
}

class _NavDef {
  final IconData icon;
  final String label;
  const _NavDef(this.icon, this.label);
}

class _NavItem extends StatelessWidget {
  final _NavDef def;
  final bool active;
  final VoidCallback onTap;
  const _NavItem({required this.def, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(width: 6, height: 6, margin: const EdgeInsets.only(bottom: 4), decoration: BoxDecoration(color: active ? Colors.white : Colors.transparent, shape: BoxShape.circle)),
          Icon(def.icon, color: Colors.white.withValues(alpha: active ? 1 : 0.7), size: 24),
          const SizedBox(height: 3),
          Text(def.label, style: TextStyle(color: Colors.white.withValues(alpha: active ? 1 : 0.75), fontSize: 11, fontWeight: active ? FontWeight.w700 : FontWeight.w400)),
        ],
      ),
    );
  }
}

void _toast(BuildContext context, String m) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(m),
    backgroundColor: AppTheme.brandGreen,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  ));
}

class _HomeBody extends StatelessWidget {
  const _HomeBody();

  @override
  Widget build(BuildContext context) {
    final service = Provider.of<MockService>(context);
    final first = service.user.fullName.split(' ').first;
    final initials = service.user.fullName.split(' ').map((e) => e.isNotEmpty ? e[0] : '').take(2).join();

    final homeItems = <ServiceItem>[
      ServiceItem(label: 'Send Money', icon: Icons.account_balance_wallet, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SendMoneyScreen()))),
      ServiceItem(label: 'Cash In/Out', icon: Icons.currency_exchange, onTap: () => _toast(context, 'Cash In/Out coming soon')),
      ServiceItem(label: 'Airtime/Buy Package', icon: Icons.card_giftcard, badge: 'Up to 35%', onTap: () => _toast(context, 'Airtime coming soon')),
      ServiceItem(label: 'Zemen GEBEYA', logoText: 'Zemen', logoColor: const Color(0xFF0E5A2E), onTap: () => _toast(context, 'Zemen GEBEYA coming soon')),
      ServiceItem(label: 'Financial Service With Dashen', logoText: 'Dashen', logoColor: const Color(0xFF003DA5), onTap: () => _toast(context, 'Dashen service coming soon')),
      ServiceItem(label: 'Financial Service With CBE', logoText: 'CBE', logoColor: const Color(0xFF00529B), onTap: () => _toast(context, 'CBE service coming soon')),
      ServiceItem(label: 'Financial Service with Siinqee', logoText: 'Siinqee', logoColor: const Color(0xFFE07B00), onTap: () => _toast(context, 'Siinqee service coming soon')),
      ServiceItem(label: 'Transfer to Bank', icon: Icons.account_balance, onTap: () => _toast(context, 'Transfer to Bank coming soon')),
    ];

    return Stack(
      children: [
        SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const BrandBar(),
              ClipRRect(
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
                child: Container(
                  decoration: const BoxDecoration(gradient: LinearGradient(colors: [AppTheme.brandGreen, AppTheme.brandGreenDark], begin: Alignment.topLeft, end: Alignment.bottomRight)),
                  child: Stack(
                    children: [
                      const WaveBackground(color: Colors.white, opacity: 0.10, count: 4),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 22),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                CircleAvatar(radius: 20, backgroundColor: Colors.white, child: Text(initials, style: const TextStyle(color: AppTheme.brandGreen, fontWeight: FontWeight.w700))),
                                const SizedBox(width: 10),
                                Expanded(child: Text('Selam, $first', style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600))),
                                const Icon(Icons.search, color: Colors.white),
                                const SizedBox(width: 14),
                                const Icon(Icons.notifications_outlined, color: Colors.white),
                                const SizedBox(width: 12),
                                const Text('Eng', style: TextStyle(color: Colors.white, fontSize: 13)),
                                const Icon(Icons.arrow_drop_down, color: Colors.white),
                              ],
                            ),
                            const SizedBox(height: 20),
                            BalanceCard(balance: service.user.balance),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                color: AppTheme.accentOrange,
                height: 28,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: const MarqueeText(
                  text: 'ONE APP FOR ALL YOUR NEEDS!     •     ONE telebirr     •     ENDLESS POSSIBILITIES     •     ',
                  style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(height: 12),
              ServiceGrid(items: homeItems),
              const SizedBox(height: 16),
              const Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: AutoPromoCarousel()),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: AppTheme.actionBlue),
                    onPressed: () => _toast(context, 'QR scanner coming soon'),
                    child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(Icons.qr_code_scanner, color: Colors.white),
                      SizedBox(width: 8),
                      Text('Scan QR', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                    ]),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
        Positioned(
          right: 16,
          bottom: 16,
          child: Material(
            color: Colors.white,
            elevation: 4,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => _toast(context, 'Location services (demo)'),
              child: const SizedBox(width: 52, height: 52, child: Icon(Icons.location_on, color: AppTheme.brandGreen, size: 30)),
            ),
          ),
        ),
      ],
    );
  }
}

class _AppsScreen extends StatelessWidget {
  const _AppsScreen();

  @override
  Widget build(BuildContext context) {
    final items = <ServiceItem>[
      ServiceItem(label: 'Pay Bills', icon: Icons.receipt_long, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PayBillsScreen()))),
      ServiceItem(label: 'Buy Airtime', icon: Icons.card_giftcard, onTap: () => _toast(context, 'Coming soon')),
      ServiceItem(label: 'Merchant Pay', icon: Icons.storefront, iconColor: Colors.pink, onTap: () => _toast(context, 'Coming soon')),
      ServiceItem(label: 'Savings', icon: Icons.savings, iconColor: Colors.indigo, onTap: () => _toast(context, 'Coming soon')),
      ServiceItem(label: 'Loans', icon: Icons.request_page, iconColor: Colors.teal, onTap: () => _toast(context, 'Coming soon')),
      ServiceItem(label: 'Insurance', icon: Icons.shield, iconColor: Colors.blue, onTap: () => _toast(context, 'Coming soon')),
      ServiceItem(label: 'Tickets', icon: Icons.confirmation_number, iconColor: AppTheme.accentOrange, onTap: () => _toast(context, 'Coming soon')),
      ServiceItem(label: 'More', icon: Icons.more_horiz, iconColor: AppTheme.textGrey, onTap: () => _toast(context, 'Coming soon')),
    ];
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(padding: EdgeInsets.fromLTRB(20, 16, 20, 8), child: Text('Apps', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.textDark))),
          Expanded(child: SingleChildScrollView(child: ServiceGrid(items: items))),
        ],
      ),
    );
  }
}

class _EngageScreen extends StatelessWidget {
  const _EngageScreen();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.chat_bubble_outline, size: 56, color: AppTheme.brandGreen.withValues(alpha: 0.7)),
            const SizedBox(height: 12),
            const Text('Engage', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
            const SizedBox(height: 6),
            const Text('Rewards & campaigns coming soon', style: TextStyle(color: AppTheme.textGrey)),
          ],
        ),
      ),
    );
  }
}