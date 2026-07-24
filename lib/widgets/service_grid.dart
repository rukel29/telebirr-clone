import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ServiceItem {
  final String label;
  final IconData? icon;
  final Color? iconColor;
  final String? logoText;
  final Color? logoColor;
  final String? badge;
  final VoidCallback onTap;
  const ServiceItem({required this.label, required this.onTap, this.icon, this.iconColor, this.logoText, this.logoColor, this.badge});
}

class ServiceGrid extends StatelessWidget {
  final List<ServiceItem> items;
  final int crossAxisCount;
  const ServiceGrid({super.key, required this.items, this.crossAxisCount = 4});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 8),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: crossAxisCount, childAspectRatio: 0.78, crossAxisSpacing: 12, mainAxisSpacing: 12),
        itemCount: items.length,
        itemBuilder: (context, index) => ServiceTile(item: items[index]),
      ),
    );
  }
}

class ServiceTile extends StatelessWidget {
  final ServiceItem item;
  const ServiceTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.cardWhite,
      borderRadius: BorderRadius.circular(14),
      elevation: 1.5,
      shadowColor: Colors.black.withValues(alpha: 0.08),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: item.onTap,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (item.logoText != null)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                      decoration: BoxDecoration(color: item.logoColor ?? AppTheme.brandGreen, borderRadius: BorderRadius.circular(8)),
                      child: Text(item.logoText!, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.3)),
                    )
                  else
                    Icon(item.icon ?? Icons.apps, color: item.iconColor ?? AppTheme.brandGreen, size: 30),
                  const SizedBox(height: 10),
                  Text(item.label, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: AppTheme.textDark, height: 1.15)),
                ],
              ),
            ),
            if (item.badge != null)
              Positioned(
                left: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: const BoxDecoration(color: AppTheme.accentOrange, borderRadius: BorderRadius.only(topLeft: Radius.circular(14), bottomRight: Radius.circular(10))),
                  child: Text(item.badge!, style: const TextStyle(color: Colors.white, fontSize: 8.5, fontWeight: FontWeight.w700)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}