import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = [
      _ActionItem(
        title: 'New Listing',
        icon: Icons.add_circle_outline_rounded,
        color: const Color(0xFF69F0AE),
        route: '/create-listing',
      ),
      _ActionItem(
        title: 'My Listings',
        icon: Icons.inventory_2_outlined,
        color: const Color(0xFFFFD740),
        route: '/my-listings',
      ),
      _ActionItem(
        title: 'My Deals',
        icon: Icons.handshake_outlined,
        color: const Color(0xFF40C4FF),
        route: '/deals',
      ),
      _ActionItem(
        title: 'Logistics',
        icon: Icons.local_shipping_outlined,
        color: const Color(0xFFB388FF),
        route: '/logistics-dashboard',
      ),
      _ActionItem(
        title: 'Earnings',
        icon: Icons.account_balance_wallet_outlined,
        color: const Color(0xFFFF8A65),
        route: '/earnings',
      ),
      _ActionItem(
        title: 'AI Price',
        icon: Icons.psychology_outlined,
        color: const Color(0xFF81C784),
        route: '/pricing',
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Actions',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: actions.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemBuilder: (context, index) {
              final action = actions[index];
              return _QuickActionCard(action: action);
            },
          ),
        ],
      ),
    );
  }
}

class _ActionItem {
  final String title;
  final IconData icon;
  final Color color;
  final String route;

  _ActionItem({
    required this.title,
    required this.icon,
    required this.color,
    required this.route,
  });
}

class _QuickActionCard extends StatelessWidget {
  final _ActionItem action;

  const _QuickActionCard({required this.action});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(action.route),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF161616),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: action.color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                action.icon,
                color: action.color,
                size: 26,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              action.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
