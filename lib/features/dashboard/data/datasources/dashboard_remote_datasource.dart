import 'package:dio/dio.dart';
import '../models/dashboard_model.dart';

abstract class DashboardRemoteDataSource {
  Future<DashboardSummaryModel> getSummary();
}

class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  final Dio dio;
  DashboardRemoteDataSourceImpl(this.dio);

  @override
  Future<DashboardSummaryModel> getSummary() async {
    final res = await dio.get('/api/v1/dashboard');
    final data = res.data['data'] as Map<String, dynamic>;
    return DashboardSummaryModel.fromJson(data);
  }
}
