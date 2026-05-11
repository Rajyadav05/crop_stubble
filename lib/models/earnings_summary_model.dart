class EarningsSummaryModel {
  final double totalEarnings;
  final double pendingSettlements;
  final double completedPayments;
  final double monthlyEarnings;
  final int totalTransactions;
  final int pendingCount;
  final int completedCount;

  EarningsSummaryModel({
    required this.totalEarnings,
    required this.pendingSettlements,
    required this.completedPayments,
    required this.monthlyEarnings,
    required this.totalTransactions,
    required this.pendingCount,
    required this.completedCount,
  });

  factory EarningsSummaryModel.fromTransactions(List<dynamic> transactions) {
    double total = 0;
    double pending = 0;
    double completed = 0;
    double monthly = 0;
    int pendingCt = 0;
    int completedCt = 0;

    final now = DateTime.now();

    for (final t in transactions) {
      final net = (t['net_farmer_earning'] as num).toDouble();
      final status = t['payment_status'] as String;
      final createdAt = DateTime.parse(t['created_at'] as String);

      total += net;

      if (status == 'pending' || status == 'processing') {
        pending += net;
        pendingCt++;
      } else if (status == 'completed') {
        completed += net;
        completedCt++;
      }

      if (createdAt.year == now.year && createdAt.month == now.month) {
        monthly += net;
      }
    }

    return EarningsSummaryModel(
      totalEarnings: total,
      pendingSettlements: pending,
      completedPayments: completed,
      monthlyEarnings: monthly,
      totalTransactions: transactions.length,
      pendingCount: pendingCt,
      completedCount: completedCt,
    );
  }
}
