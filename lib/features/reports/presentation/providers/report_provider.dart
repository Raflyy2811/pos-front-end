import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/features/reports/data/datasources/report_remote_datasource.dart';
import 'package:pos_flutter/features/reports/data/repositories/report_repository_impl.dart';
import 'package:pos_flutter/features/reports/domain/entities/report_entity.dart';
import 'package:pos_flutter/shared/providers/dio_provider.dart';

final reportRemoteDataSourceProvider = Provider<ReportRemoteDataSource>((ref) {
  return ReportRemoteDataSourceImpl(ref.watch(dioProvider));
});

final reportRepositoryProvider = Provider<ReportRepositoryImpl>((ref) {
  return ReportRepositoryImpl(ref.watch(reportRemoteDataSourceProvider));
});

// ── Filter state ─────────────────────────────────────────────
final reportPeriodProvider = StateProvider<ReportPeriod>((ref) => ReportPeriod.daily);
final reportSelectedDateProvider = StateProvider<DateTime>((ref) => DateTime.now());
final reportSelectedMonthProvider = StateProvider<int>((ref) => DateTime.now().month);
final reportSelectedYearProvider = StateProvider<int>((ref) => DateTime.now().year);

/// Range dipakai untuk best-selling & cashier performance.
/// Default: 30 hari terakhir.
final reportDateRangeProvider = StateProvider<DateTimeRange>((ref) {
  final now = DateTime.now();
  return DateTimeRange(start: now.subtract(const Duration(days: 30)), end: now);
});

class DateTimeRange {
  final DateTime start;
  final DateTime end;
  const DateTimeRange({required this.start, required this.end});
}

// ── Daily report ─────────────────────────────────────────────
final dailyReportProvider =
    AsyncNotifierProvider<DailyReportNotifier, DailyReportEntity>(
  DailyReportNotifier.new,
);

class DailyReportNotifier extends AsyncNotifier<DailyReportEntity> {
  @override
  Future<DailyReportEntity> build() async {
    final date = ref.watch(reportSelectedDateProvider);
    return ref.watch(reportRepositoryProvider).getDailyReport(date);
  }
}

// ── Monthly report ───────────────────────────────────────────
final monthlyReportProvider =
    AsyncNotifierProvider<MonthlyReportNotifier, MonthlyReportEntity>(
  MonthlyReportNotifier.new,
);

class MonthlyReportNotifier extends AsyncNotifier<MonthlyReportEntity> {
  @override
  Future<MonthlyReportEntity> build() async {
    final month = ref.watch(reportSelectedMonthProvider);
    final year = ref.watch(reportSelectedYearProvider);
    return ref.watch(reportRepositoryProvider).getMonthlyReport(
          month: month,
          year: year,
        );
  }
}

// ── Best selling ─────────────────────────────────────────────
final bestSellingProvider =
    AsyncNotifierProvider<BestSellingNotifier, List<BestSellingProductEntity>>(
  BestSellingNotifier.new,
);

class BestSellingNotifier
    extends AsyncNotifier<List<BestSellingProductEntity>> {
  @override
  Future<List<BestSellingProductEntity>> build() async {
    final range = ref.watch(reportDateRangeProvider);
    return ref.watch(reportRepositoryProvider).getBestSelling(
          startDate: range.start,
          endDate: range.end,
          limit: 10,
        );
  }
}

// ── Cashier performance ──────────────────────────────────────
final cashierPerformanceProvider = AsyncNotifierProvider<
    CashierPerformanceNotifier, List<CashierPerformanceEntity>>(
  CashierPerformanceNotifier.new,
);

class CashierPerformanceNotifier
    extends AsyncNotifier<List<CashierPerformanceEntity>> {
  @override
  Future<List<CashierPerformanceEntity>> build() async {
    final range = ref.watch(reportDateRangeProvider);
    return ref.watch(reportRepositoryProvider).getCashierPerformance(
          startDate: range.start,
          endDate: range.end,
        );
  }
}