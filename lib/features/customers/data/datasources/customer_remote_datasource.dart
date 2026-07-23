import 'package:dio/dio.dart';
import 'package:pos_flutter/core/network/api_exception.dart';
import 'package:pos_flutter/features/customers/data/models/customer_model.dart';

abstract class CustomerRemoteDataSource {
  Future<CustomerListResponse> getCustomers({
    String? query,
    int page = 1,
    int limit = 20,
  });
  Future<CustomerModel> getCustomerById(String id);
  Future<CustomerModel?> getCustomerByPhone(String phone);
  Future<CustomerModel> createCustomer(Map<String, dynamic> data);
  Future<CustomerModel> updateCustomer(String id, Map<String, dynamic> data);
  Future<void> deleteCustomer(String id);
  Future<List<CustomerTransactionModel>> getCustomerTransactions(String id);
  Future<CustomerModel> adjustPoints(String id, int points, String? notes);
}

class CustomerRemoteDataSourceImpl implements CustomerRemoteDataSource {
  final Dio _dio;

  CustomerRemoteDataSourceImpl(this._dio);

  @override
  Future<CustomerListResponse> getCustomers({
    String? query,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dio.get(
        '/api/v1/customers',
        queryParameters: {
          if (query != null && query.isNotEmpty) 'q': query,
          'page': page,
          'limit': limit,
        },
      );
      return CustomerListResponse(
        data: (response.data['data'] as List)
            .map((e) => CustomerModel.fromJson(e))
            .toList(),
        meta: CustomerMeta.fromJson(response.data['meta']),
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<CustomerModel> getCustomerById(String id) async {
    try {
      final response = await _dio.get('/api/v1/customers/$id');
      return CustomerModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<CustomerModel?> getCustomerByPhone(String phone) async {
    try {
      final response = await _dio.get('/api/v1/customers/phone/$phone');
      return CustomerModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<CustomerModel> createCustomer(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post('/api/v1/customers', data: data);
      return CustomerModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<CustomerModel> updateCustomer(
      String id, Map<String, dynamic> data) async {
    try {
      final response = await _dio.put('/api/v1/customers/$id', data: data);
      return CustomerModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<void> deleteCustomer(String id) async {
    try {
      await _dio.delete('/api/v1/customers/$id');
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<List<CustomerTransactionModel>> getCustomerTransactions(
      String id) async {
    try {
      final response = await _dio.get('/api/v1/customers/$id/transactions');
      return (response.data['data'] as List)
          .map((e) => CustomerTransactionModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }

  @override
  Future<CustomerModel> adjustPoints(
      String id, int points, String? notes) async {
    try {
      final response = await _dio.post(
        '/api/v1/customers/$id/points',
        data: {
          'points': points,
          if (notes != null && notes.isNotEmpty) 'notes': notes,
        },
      );
      return CustomerModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    }
  }
}
