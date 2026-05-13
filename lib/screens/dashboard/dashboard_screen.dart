import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/farmer_model.dart';
import '../../models/dashboard_models.dart';
import '../../providers/auth_provider.dart';
import '../../providers/farmer_profile_provider.dart';
import '../../providers/dashboard_provider.dart';
import '../../widgets/dashboard/dashboard_header.dart';
import '../../widgets/dashboard/weather_card.dart';
import '../../widgets/dashboard/quick_actions_grid.dart';
import '../../widgets/dashboard/profit_overview_card.dart';
import '../../widgets/dashboard/ai_insight_card.dart';
import '../../widgets/dashboard/logistics_opportunities_section.dart';
import '../../widgets/dashboard/recent_activity_section.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = ref.read(currentUserProvider);
      final profileState = ref.read(farmerProfileProvider);
      if (user != null && profileState is AsyncLoading) {
        ref.read(farmerProfileProvider.notifier).loadProfile(user['id'] as String);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final profileAsync = ref.watch(farmerProfileProvider);
    final dashboardDataAsync = ref.watch(dashboardDataProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      body: profileAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: Color(0xFF00E676)),
        ),
        error: (e, _) => _buildErrorState(e.toString(), () {
          if (user != null) {
            ref.read(farmerProfileProvider.notifier).loadProfile(user['id'] as String);
          }
        }),
        data: (farmer) {
          return dashboardDataAsync.when(
            loading: () => _DashboardLoading(
              farmer: farmer,
              userName: user?['full_name'] as String? ?? 'Farmer',
            ),
            error: (e, _) => _buildErrorState(e.toString(), () {
              ref.invalidate(dashboardDataProvider);
            }),
            data: (data) => _DashboardBody(
              farmer: farmer,
              userName: user?['full_name'] as String? ?? 'Farmer',
              data: data,
              onRefresh: () async {
                ref.invalidate(dashboardDataProvider);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildErrorState(String error, VoidCallback onRetry) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded, color: Colors.redAccent, size: 48),
            const SizedBox(height: 16),
            const Text(
              'Failed to load dashboard',
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              error,
              style: const TextStyle(color: Colors.white54, fontSize: 13),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, color: Colors.white),
              label: const Text('Retry', style: TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2E7D32)),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardBody extends StatelessWidget {
  final Farmer? farmer;
  final String userName;
  final DashboardAggregatedData data;
  final Future<void> Function() onRefresh;

  const _DashboardBody({
    required this.farmer,
    required this.userName,
    required this.data,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: const Color(0xFF00E676),
      backgroundColor: const Color(0xFF1a1a1a),
      onRefresh: onRefresh,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DashboardHeader(
                    farmer: farmer,
                    userName: userName,
                    onProfileTap: () => context.push('/profile'),
                  ),
                  const WeatherCard(),
                  const SizedBox(height: 24),
                  ProfitOverviewCard(
                    totalEarnings: data.totalEarnings,
                    pendingPayments: data.pendingPayments,
                    activeListings: data.activeListingsCount,
                    estimatedValue: data.estimatedValue,
                    carbonSaved: data.carbonSaved,
                  ),
                  const SizedBox(height: 24),
                  const QuickActionsGrid(),
                  const SizedBox(height: 24),
                  if (data.aiInsight != null) ...[
                    AIInsightCard(insight: data.aiInsight!),
                    const SizedBox(height: 24),
                  ],
                  if (data.logisticsJobs.isNotEmpty) ...[
                    LogisticsOpportunitiesSection(opportunities: data.logisticsJobs),
                    const SizedBox(height: 24),
                  ],
                  if (data.recentActivities.isNotEmpty) ...[
                    RecentActivitySection(activities: data.recentActivities),
                  ] else ...[
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'No recent activity yet.',
                        style: TextStyle(color: Colors.white54, fontSize: 13),
                      ),
                    ),
                  ],
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Custom Loading State (Shimmer) ──────────────────────────────────────────

class _DashboardLoading extends StatefulWidget {
  final Farmer? farmer;
  final String userName;

  const _DashboardLoading({required this.farmer, required this.userName});

  @override
  State<_DashboardLoading> createState() => _DashboardLoadingState();
}

class _DashboardLoadingState extends State<_DashboardLoading> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000))..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.3, end: 0.7).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const NeverScrollableScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: SafeArea(
            bottom: false,
            child: AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return Opacity(
                  opacity: _animation.value,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DashboardHeader(
                        farmer: widget.farmer,
                        userName: widget.userName,
                        onProfileTap: () {},
                      ),
                      const WeatherCard(),
                      const SizedBox(height: 24),
                      _buildShimmerCard(context, height: 200),
                      const SizedBox(height: 24),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: _buildShimmerBox(width: 120, height: 20),
                      ),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Row(
                          children: [
                            Expanded(child: _buildShimmerBox(width: double.infinity, height: 80)),
                            const SizedBox(width: 12),
                            Expanded(child: _buildShimmerBox(width: double.infinity, height: 80)),
                            const SizedBox(width: 12),
                            Expanded(child: _buildShimmerBox(width: double.infinity, height: 80)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildShimmerCard(context, height: 100),
                      const SizedBox(height: 100),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShimmerCard(BuildContext context, {required double height}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFF1a1a1a),
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  Widget _buildShimmerBox({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
