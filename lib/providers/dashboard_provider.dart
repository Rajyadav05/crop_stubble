import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/dashboard_models.dart';
import 'payments_provider.dart';
import 'listing_provider.dart';
import 'pricing_provider.dart';
import 'logistics_provider.dart';
import 'notifications_provider.dart';
import '../models/transaction_model.dart';
import '../models/notification_model.dart';
import '../models/logistics_model.dart';
import '../models/listing_model.dart';
import '../utils/currency_formatter.dart';

final dashboardDataProvider = FutureProvider<DashboardAggregatedData>((ref) async {
  // We use .future to wait for all of these concurrent requests to finish.
  final earningsFuture = ref.watch(earningsSummaryProvider.future);
  final listingsFuture = ref.watch(farmerListingsProvider.future);
  final pricingFuture = ref.watch(pricingHistoryProvider.future);
  final logisticsFuture = ref.watch(logisticsTasksProvider.future);
  final transactionsFuture = ref.watch(farmerTransactionsProvider.future);
  final notificationsFuture = ref.watch(notificationsProvider.future);

  final results = await Future.wait([
    earningsFuture,
    listingsFuture,
    pricingFuture,
    logisticsFuture,
    transactionsFuture,
    notificationsFuture,
  ]);

  final earnings = results[0] as dynamic; // EarningsSummaryModel
  final listings = results[1] as List<ListingModel>;
  final pricingHistory = results[2] as List<dynamic>; // PricingEstimation
  final logisticsTasks = results[3] as List<LogisticsModel>;
  final transactions = results[4] as List<TransactionModel>;
  final notifications = results[5] as List<NotificationModel>;

  // --- Calculate Metrics ---
  int activeListings = listings.where((l) => l.status == ListingStatus.approved).length;
  
  double carbonSaved = 0;
  double estimatedValue = 0;
  for (var listing in listings) {
    if (listing.status != ListingStatus.deleted && listing.status != ListingStatus.rejected) {
      estimatedValue += listing.estimatedMarketPrice;
      // Rough calc: 1 tonne of stubble = ~1.2 tonnes of CO2 saved from burning
      carbonSaved += (listing.residueQuantity * 1.2);
    }
  }

  // --- Compile AI Insight ---
  AIInsightData? aiInsight;
  if (pricingHistory.isNotEmpty) {
    final latest = pricingHistory.first;
    double expected = latest.basePrice;
    double suggested = latest.suggestedPrice;
    
    if (suggested > expected) {
      final change = ((suggested - expected) / expected) * 100;
      aiInsight = AIInsightData(
        title: "High Demand Detected",
        description: "${latest.cropType} prices have increased due to local factory demand.",
        iconType: "trend_up",
        valueChange: change,
      );
    } else {
      aiInsight = AIInsightData(
        title: "Stable Market",
        description: "Prices for ${latest.cropType} are stable in your district.",
        iconType: "stable",
        valueChange: 0,
      );
    }
  } else {
     aiInsight = const AIInsightData(
        title: "AI Analysis Ready",
        description: "Create a listing to get real-time price predictions based on market data.",
        iconType: "info",
        valueChange: 0,
      );
  }

  // --- Compile Unified Timeline ---
  List<RecentActivityItem> recentActivities = [];

  // Add Notifications
  for (var n in notifications) {
    recentActivities.add(RecentActivityItem(
      id: 'notif_${n.id}',
      title: n.title,
      subtitle: n.message,
      date: n.createdAt,
      type: 'notification',
      status: n.notificationType.displayName,
    ));
  }

  // Add Transactions
  for (var t in transactions) {
    recentActivities.add(RecentActivityItem(
      id: 'tx_${t.id}',
      title: 'Payment ${t.paymentStatus.displayName}',
      subtitle: 'Amount: ${CurrencyFormatter.format(t.amount)}',
      date: t.createdAt,
      type: 'transaction',
      status: t.paymentStatus.displayName,
    ));
  }

  // Add Logistics
  for (var l in logisticsTasks) {
    recentActivities.add(RecentActivityItem(
      id: 'log_${l.id}',
      title: 'Logistics Update',
      subtitle: 'Driver assigned to order',
      date: l.updatedAt,
      type: 'logistics',
      status: l.status.displayName,
    ));
  }

  // Add New Listings
  for (var l in listings) {
    recentActivities.add(RecentActivityItem(
      id: 'list_${l.id}',
      title: 'Listing ${l.status.displayName}',
      subtitle: '${l.residueQuantity} Tons of ${l.cropType}',
      date: l.createdAt,
      type: 'listing',
      status: l.status.displayName,
    ));
  }

  // Sort by date descending
  recentActivities.sort((a, b) => b.date.compareTo(a.date));
  
  // Take top 10 for dashboard
  if (recentActivities.length > 10) {
    recentActivities = recentActivities.sublist(0, 10);
  }

  return DashboardAggregatedData(
    totalEarnings: earnings.totalEarnings,
    pendingPayments: earnings.pendingSettlements,
    activeListingsCount: activeListings,
    estimatedValue: estimatedValue,
    carbonSaved: carbonSaved,
    aiInsight: aiInsight,
    logisticsJobs: logisticsTasks.where((l) => l.status == LogisticsStatus.pickup_pending).toList(),
    recentActivities: recentActivities,
  );
});
