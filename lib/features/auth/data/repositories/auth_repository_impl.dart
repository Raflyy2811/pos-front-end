import 'package:pos_flutter/core/network/api_exception.dart';
import 'package:pos_flutter/core/storage/token_storage.dart';
import 'package:pos_flutter/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:pos_flutter/features/auth/domain/entities/user_entity.dart';
import 'package:pos_flutter/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final TokenStorage _tokenStorage;

  AuthRepositoryImpl(this._remoteDataSource, this._tokenStorage);

  @override
  Future<UserEntity> login(String username, String password) async {
    try {
      final result = await _remoteDataSource.login(username, password);

      await _tokenStorage.saveTokens(
        accessToken: result.accessToken,
        refreshToken: result.refreshToken,
      );

      return UserEntity(
        id: result.user.id,
        name: result.user.name,
        username: result.user.username,
        role: result.user.role,
        email: result.user.email,
        branchId: result.user.branch?.id,
        branchName: result.user.branch?.name,
      );
    } on ApiException {
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    try {
      final refreshToken = await _tokenStorage.getRefreshToken();
      if (refreshToken != null) {
        await _remoteDataSource.logout(refreshToken);
      }
    } finally {
      await _tokenStorage.clearAll();
    }
  }

  @override
  Future<UserEntity> getProfile() async {
    final user = await _remoteDataSource.getProfile();
    return UserEntity(
      id: user.id,
      name: user.name,
      username: user.username,
      role: user.role,
      email: user.email,
    );
  }

  @override
  Future<bool> isLoggedIn() => _tokenStorage.hasTokens();
}
