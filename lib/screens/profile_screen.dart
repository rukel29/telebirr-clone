import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../services/mock_service.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final service = Provider.of<MockService>(context);
    final initials = service.user.fullName.split(' ').map((e) => e.isNotEmpty ? e[0] : '').take(2).join();
    return SafeArea(child: SingleChildScrollView(child: Column(children: [
      const SizedBox(height: 24),
      CircleAvatar(radius: 44, backgroundColor: AppTheme.brandGreenLight, child: Text(initials, style: const TextStyle(color: AppTheme.brandGreen, fontSize: 30, fontWeight: FontWeight.w700))),
      const SizedBox(height: 12),
      Text(service.user.fullName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.textDark)),
      Text('+251 ${service.user.phone}', style: const TextStyle(fontSize: 14, color: AppTheme.textGrey)),
      const SizedBox(height: 8),
      Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4), decoration: BoxDecoration(color: AppTheme.brandGreenLight, borderRadius: BorderRadius.circular(12)),
        child: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.verified, size: 14, color: AppTheme.brandGreen), SizedBox(width: 4), Text('Verified', style: TextStyle(fontSize: 12, color: AppTheme.brandGreen, fontWeight: FontWeight.w600))])),
      const SizedBox(height: 28),
      _item(context, Icons.person_outline, 'Edit Profile'),
      _item(context, Icons.lock_outline, 'Change PIN'),
      _item(context, Icons.security, 'Security Settings'),
      _item(context, Icons.account_balance, 'Linked Banks'),
      _item(context, Icons.notifications_outlined, 'Notifications'),
      _item(context, Icons.language, 'Language'),
      _item(context, Icons.help_outline, 'Help & Support'),
      _item(context, Icons.info_outline, 'About'),
      const SizedBox(height: 16),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: SizedBox(width: double.infinity, child: OutlinedButton(
        onPressed: () => Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const LoginScreen()), (r) => false),
        style: OutlinedButton.styleFrom(foregroundColor: AppTheme.errorRed, side: const BorderSide(color: AppTheme.errorRed), padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        child: const Text('Logout')))),
      const SizedBox(height: 32),
    ])));
  }

  Widget _item(BuildContext context, IconData icon, String title) {
    return Padding(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4), child: ListTile(
      leading: Icon(icon, color: AppTheme.brandGreen),
      title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, color: AppTheme.textGrey),
      onTap: () {}, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), tileColor: AppTheme.cardWhite));
  }
}