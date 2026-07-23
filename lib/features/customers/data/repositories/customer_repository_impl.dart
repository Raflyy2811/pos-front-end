import 'package:pos_flutter/features/customers/data/datasources/customer_remote_datasource.dart';
import 'package:pos_flutter/features/customers/data/models/customer_model.dart';

class CustomerRepositoryImpl {
  final CustomerRemoteDataSource _remote;

  CustomerRepositoryImpl(this._remote);

  Future<CustomerListResponse> getCustomers({
    String? query,
    int page = 1,
    int limit = 20,
  }) =>
      _remote.getCustomers(query: query, page: page, limit: limit);

  Future<CustomerModel> getCustomerById(String id) =>
      _remote.getCustomerById(id);

  Future<CustomerModel?> getCustomerByPhone(String phone) =>
      _remote.getCustomerByPhone(phone);

  Future<CustomerModel> createCustomer(Map<String, dynamic> data) =>
      _remote.createCustomer(data);

  Future<CustomerModel> updateCustomer(String id, Map<String, dynamic> data) =>
      _remote.updateCustomer(id, data);

  Future<void> deleteCustomer(String id) => _remote.deleteCustomer(id);

  Future<List<CustomerTransactionModel>> getCustomerTransactions(String id) =>
      _remote.getCustomerTransactions(id);

  Future<CustomerModel> adjustPoints(String id, int points, String? notes) =>
      _remote.adjustPoints(id, points, notes);
}
