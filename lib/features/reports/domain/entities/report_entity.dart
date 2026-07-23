enum ReportPeriod { daily, monthly }

class PaymentBreakdownEntity {
  final String method;
  final double total;
  final int count;

  const PaymentBreakdownEntity({
    required this.method,
    required this.total,
    required this.count,
  });
}

class BestSellingProductEntity {
  final int rank;
  final String productId;
  final String productName;
  final String? productSku;
  final String? categoryName;
  final int currentStock;
  final int quantitySold;
  final double revenue;
  final int transactionCount;

  const BestSellingProductEntity({
    required this.rank,
    required this.productId,
    required this.productName,
    this.productSku,
    this.categoryName,
    required this.currentStock,
    required this.quantitySold,
    required this.revenue,
    required this.transactionCount,
  });
}

class DailyReportEntity {
  final DateTime date;
  final int totalTransactions;
  final double totalRevenue;
  final double totalDiscount;
  final double totalTax;
  final double averageTransaction;
  final double maxTransaction;
  final double minTransaction;
  final List<PaymentBreakdownEntity> paymentBreakdown;
  final List<BestSellingProductEntity> topProducts;

  const DailyReportEntity({
    required this.date,
    required this.totalTransactions,
    required this.totalRevenue,
    required this.totalDiscount,
    required this.totalTax,
    required this.averageTransaction,
    required this.maxTransaction,
    required this.minTransaction,
    required this.paymentBreakdown,
    required this.topProducts,
  });
}

class MonthlyReportEntity {
  final int year;
  final int month;
  final int totalTransactions;
  final double totalRevenue;
  final double totalDiscount;
  final double averageTransaction;
  final List<PaymentBreakdownEntity> paymentBreakdown;
  final List<BestSellingProductEntity> topProducts;

  const MonthlyReportEntity({
    required this.year,
    required this.month,
    required this.totalTransactions,
    required this.totalRevenue,
    required this.totalDiscount,
    required this.averageTransaction,
    required this.paymentBreakdown,
    required this.topProducts,
  });
}

class CashierPerformanceEntity {
  final String cashierId;
  final String cashierName;
  final String? cashierUsername;
  final double totalSales;
  final int transactionCount;
  final double averageTransaction;

  const CashierPerformanceEntity({
    required this.cashierId,
    required this.cashierName,
    this.cashierUsername,
    required this.totalSales,
    required this.transactionCount,
    required this.averageTransaction,
  });
}
