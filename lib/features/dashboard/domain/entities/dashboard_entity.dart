class DashboardSummaryEntity {
  final double todaySales;
  final int todayTransactions;
  final double monthSales;
  final int monthTransactions;
  final List<LowStockItemEntity> lowStockProducts;
  final List<RecentTransactionEntity> recentTransactions;

  const DashboardSummaryEntity({
    required this.todaySales,
    required this.todayTransactions,
    required this.monthSales,
    required this.monthTransactions,
    required this.lowStockProducts,
    required this.recentTransactions,
  });
}

class LowStockItemEntity {
  final String id;
  final String name;
  final int stock;
  final int minStock;

  const LowStockItemEntity({
    required this.id,
    required this.name,
    required this.stock,
    required this.minStock,
  });
}

class RecentTransactionEntity {
  final String id;
  final String invoiceNumber;
  final double total;
  final String cashierName;
  final DateTime createdAt;

  const RecentTransactionEntity({
    required this.id,
    required this.invoiceNumber,
    required this.total,
    required this.cashierName,
    required this.createdAt,
  });
}
