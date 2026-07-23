import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import '../models/report_model.dart';

abstract class ReportRemoteDataSource {
  Future<DailyReportModel> getDailyReport(DateTime date);
  Future<MonthlyReportModel> getMonthlyReport({required int month, required int year});
  Future<List<BestSellingProductModel>> getBestSelling({
    required DateTime startDate,
    required DateTime endDate,
    int limit,
  });
  Future<List<CashierPerformanceModel>> getCashierPerformance({
    required DateTime startDate,
    required DateTime endDate,
  });
}

class ReportRemoteDataSourceImpl implements ReportRemoteDataSource {
  final Dio dio;
  ReportRemoteDataSourceImpl(this.dio);

  static final _dateFmt = DateFormat('yyyy-MM-dd');

  @override
  Future<DailyReportModel> getDailyReport(DateTime date) async {
    final res = await dio.get(
      '/api/v1/reports/daily',
      queryParameters: {'date': _dateFmt.format(date)},
    );
    final data = res.data['data'] as Map<String, dynamic>;
    return DailyReportModel.fromJson(data);
  }

  @override
  Future<MonthlyReportModel> getMonthlyReport({
    required int month,
    required int year,
  }) async {
    final res = await dio.get(
      '/api/v1/reports/monthly',
      queryParameters: {'month': month, 'year': year},
    );
    final data = res.data['data'] as Map<String, dynamic>;
    return MonthlyReportModel.fromJson(data);
  }

  @override
  Future<List<BestSellingProductModel>> getBestSelling({
    required DateTime startDate,
    required DateTime endDate,
    int limit = 10,
  }) async {
    final res = await dio.get(
      '/api/v1/reports/best-selling',
      queryParameters: {
        'startDate': _dateFmt.format(startDate),
        'endDate': _dateFmt.format(endDate),
        'limit': limit,
      },
    );
    final list = (res.data['data'] as List).cast<Map<String, dynamic>>();
    return list.map((e) => BestSellingProductModel.fromJson(e)).toList();
  }

  @override
  Future<List<CashierPerformanceModel>> getCashierPerformance({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final res = await dio.get(
      '/api/v1/reports/cashiers',
      queryParameters: {
        'startDate': _dateFmt.format(startDate),
        'endDate': _dateFmt.format(endDate),
      },
    );
    final list = (res.data['data'] as List).cast<Map<String, dynamic>>();
    return list.map((e) => CashierPerformanceModel.fromJson(e)).toList();
  }
}
