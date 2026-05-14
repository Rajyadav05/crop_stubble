import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/order_model.dart';
import '../../providers/order_provider.dart';
import '../../widgets/orders/order_card.dart';
import '../../core/localization/localization_helper.dart';
import '../../core/localization/localization_helper.dart';

class DealsScreen extends ConsumerStatefulWidget {
  const DealsScreen({super.key});

  @override
  ConsumerState<DealsScreen> createState() => _DealsScreenState();
}

class _DealsScreenState extends ConsumerState<DealsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ordersAsync = ref.watch(farmerOrdersProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: Text(l10n.dealManagement),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: const Color(0xFF00E676),
          labelColor: const Color(0xFF00E676),
          unselectedLabelColor: Colors.white54,
          tabs: [
            Tab(text: l10n.incomingRequests),
            Tab(text: l10n.activeDeals),
            Tab(text: l10n.completedDeals),
            Tab(text: l10n.rejectedDeals),
          ],
        ),
      ),
      body: ordersAsync.when(
        loading: () => const Center(
            child: CircularProgressIndicator(color: Color(0xFF00E676))),
        error: (e, _) => Center(
            child: Text(l10n.errorLoadingListing(e.toString()),
                style: const TextStyle(color: Colors.redAccent))),
        data: (orders) {
          final incoming =
              orders.where((o) => o.status == OrderStatus.requested).toList();
          final active = orders
              .where((o) =>
                  o.status == OrderStatus.accepted ||
                  o.status == OrderStatus.pickup_pending)
              .toList();
          final completed =
              orders.where((o) => o.status == OrderStatus.completed).toList();
          final rejected =
              orders.where((o) => o.status == OrderStatus.rejected).toList();

          return Column(
            children: [
              _buildStatsHeader(
                  incoming.length, active.length, completed.length, l10n),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildOrderList(incoming, l10n.noIncomingRequests),
                    _buildOrderList(active, l10n.noActiveDeals),
                    _buildOrderList(completed, l10n.noCompletedDealsYet),
                    _buildOrderList(rejected, l10n.noRejectedDeals),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatsHeader(
      int incoming, int active, int completed, dynamic l10n) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        children: [
          _StatCard(
              label: l10n.requests,
              value: incoming,
              color: Colors.orangeAccent),
          const SizedBox(width: 8),
          _StatCard(
              label: l10n.active,
              value: active,
              color: const Color(0xFF00E676)),
          const SizedBox(width: 8),
          _StatCard(
              label: l10n.completed,
              value: completed,
              color: const Color(0xFFE040FB)),
        ],
      ),
    );
  }

  Widget _buildOrderList(List<OrderModel> orders, String emptyMessage) {
    if (orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.receipt_long_rounded,
                size: 64, color: Colors.white24),
            const SizedBox(height: 16),
            Text(emptyMessage,
                style: const TextStyle(color: Colors.white54, fontSize: 16)),
          ],
        ),
      );
    }

    return RefreshIndicator(
      color: const Color(0xFF00E676),
      onRefresh: () async => ref.invalidate(farmerOrdersProvider),
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return OrderCard(order: orders[index]);
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const _StatCard(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Text(
              value.toString(),
              style: TextStyle(
                  color: color, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
