import '../entities/report_entity.dart';

abstract class ReportRepository {
  Future<DailyReportEntity> getDailyReport(DateTime date);

  Future<MonthlyReportEntity> getMonthlyReport({
    required int month,
    required int year,
  });

  Future<List<BestSellingProductEntity>> getBestSelling({
    required DateTime startDate,
    required DateTime endDate,
    int limit = 10,
  });

  Future<List<CashierPerformanceEntity>> getCashierPerformance({
    required DateTime startDate,
    required DateTime endDate,
  });
}
