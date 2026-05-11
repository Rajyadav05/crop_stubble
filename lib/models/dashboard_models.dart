import 'logistics_model.dart';

class AIInsightData {
  final String title;
  final String description;
  final String iconType; // e.g. "trend_up", "demand_high"
  final double valueChange;

  const AIInsightData({
    required this.title,
    required this.description,
    required this.iconType,
    required this.valueChange,
  });
}

class RecentActivityItem {
  final String id;
  final String title;
  final String subtitle;
  final DateTime date;
  final String type; // "notification", "transaction", "logistics", "listing", "order"
  final String status;

  const RecentActivityItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.date,
    required this.type,
    required this.status,
  });
}

class DashboardAggregatedData {
  final double totalEarnings;
  final double pendingPayments;
  final int activeListingsCount;
  final double estimatedValue;
  final double carbonSaved;
  final AIInsightData? aiInsight;
  final List<LogisticsModel> logisticsJobs;
  final List<RecentActivityItem> recentActivities;

  const DashboardAggregatedData({
    required this.totalEarnings,
    required this.pendingPayments,
    required this.activeListingsCount,
    required this.estimatedValue,
    required this.carbonSaved,
    this.aiInsight,
    required this.logisticsJobs,
    required this.recentActivities,
  });
}
