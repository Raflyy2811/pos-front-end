import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'package:pos_flutter/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:pos_flutter/features/dashboard/domain/entities/dashboard_entity.dart';
import 'package:pos_flutter/shared/providers/dio_provider.dart';

final dashboardRemoteDataSourceProvider =
    Provider<DashboardRemoteDataSource>((ref) {
  return DashboardRemoteDataSourceImpl(ref.watch(dioProvider));
});

final dashboardRepositoryProvider = Provider<DashboardRepositoryImpl>((ref) {
  return DashboardRepositoryImpl(ref.watch(dashboardRemoteDataSourceProvider));
});

final dashboardSummaryProvider =
    AsyncNotifierProvider<DashboardSummaryNotifier, DashboardSummaryEntity>(
  DashboardSummaryNotifier.new,
);

class DashboardSummaryNotifier extends AsyncNotifier<DashboardSummaryEntity> {
  @override
  Future<DashboardSummaryEntity> build() async {
    return ref.watch(dashboardRepositoryProvider).getSummary();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref.read(dashboardRepositoryProvider).getSummary(),
    );
  }
}
