import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/logistics_model.dart';
import '../../providers/logistics_provider.dart';
import '../../widgets/logistics/logistics_card_widget.dart';

class LogisticsDashboardScreen extends ConsumerStatefulWidget {
  const LogisticsDashboardScreen({super.key});

  @override
  ConsumerState<LogisticsDashboardScreen> createState() => _LogisticsDashboardScreenState();
}

class _LogisticsDashboardScreenState extends ConsumerState<LogisticsDashboardScreen> with SingleTickerProviderStateMixin {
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
    final tasksAsync = ref.watch(logisticsTasksProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: const Text('Logistics & Pickups'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: const Color(0xFFE040FB),
          labelColor: const Color(0xFFE040FB),
          unselectedLabelColor: Colors.white54,
          tabs: const [
            Tab(text: 'Pending'),
            Tab(text: 'In Transit'),
            Tab(text: 'Completed'),
            Tab(text: 'Cancelled'),
          ],
        ),
      ),
      body: tasksAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: Color(0xFFE040FB))),
        error: (e, _) => Center(child: Text('Error: $e', style: const TextStyle(color: Colors.redAccent))),
        data: (tasks) {
          final pending = tasks.where((t) => t.status == LogisticsStatus.assigned || t.status == LogisticsStatus.pickup_pending).toList();
          final inTransit = tasks.where((t) => t.status == LogisticsStatus.in_transit || t.status == LogisticsStatus.delivered).toList();
          final completed = tasks.where((t) => t.status == LogisticsStatus.completed).toList();
          final cancelled = tasks.where((t) => t.status == LogisticsStatus.cancelled).toList();

          return Column(
            children: [
              _buildStatsHeader(pending.length, inTransit.length, completed.length),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildTaskList(pending, 'No pending pickups.'),
                    _buildTaskList(inTransit, 'No biomass in transit.'),
                    _buildTaskList(completed, 'No completed deliveries.'),
                    _buildTaskList(cancelled, 'No cancelled tasks.'),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatsHeader(int pending, int inTransit, int completed) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        children: [
          _StatCard(label: 'Pending', value: pending, color: const Color(0xFF40C4FF)),
          const SizedBox(width: 8),
          _StatCard(label: 'In Transit', value: inTransit, color: const Color(0xFFE040FB)),
          const SizedBox(width: 8),
          _StatCard(label: 'Completed', value: completed, color: const Color(0xFF00E676)),
        ],
      ),
    );
  }

  Widget _buildTaskList(List<LogisticsModel> tasks, String emptyMessage) {
    if (tasks.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.local_shipping_outlined, size: 64, color: Colors.white24),
            const SizedBox(height: 16),
            Text(emptyMessage, style: const TextStyle(color: Colors.white54, fontSize: 16)),
          ],
        ),
      );
    }

    return RefreshIndicator(
      color: const Color(0xFFE040FB),
      onRefresh: () async => ref.invalidate(logisticsTasksProvider),
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: tasks.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return LogisticsCardWidget(logistics: tasks[index]);
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const _StatCard({required this.label, required this.value, required this.color});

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
              style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold),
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
