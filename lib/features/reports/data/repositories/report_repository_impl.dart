import '../../domain/entities/report_entity.dart';
import '../../domain/repositories/report_repository.dart';
import '../datasources/report_remote_datasource.dart';
import '../models/report_model.dart';

class ReportRepositoryImpl implements ReportRepository {
  final ReportRemoteDataSource remote;
  ReportRepositoryImpl(this.remote);

  @override
  Future<DailyReportEntity> getDailyReport(DateTime date) async {
    final model = await remote.getDailyReport(date);
    return model.toEntity();
  }

  @override
  Future<MonthlyReportEntity> getMonthlyReport({
    required int month,
    required int year,
  }) async {
    final model = await remote.getMonthlyReport(month: month, year: year);
    return model.toEntity();
  }

  @override
  Future<List<BestSellingProductEntity>> getBestSelling({
    required DateTime startDate,
    required DateTime endDate,
    int limit = 10,
  }) async {
    final models = await remote.getBestSelling(
      startDate: startDate,
      endDate: endDate,
      limit: limit,
    );
    return models.map((e) => e.toEntity()).toList();
  }

  @override
  Future<List<CashierPerformanceEntity>> getCashierPerformance({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final models = await remote.getCashierPerformance(
      startDate: startDate,
      endDate: endDate,
    );
    return models.map((e) => e.toEntity()).toList();
  }
}
