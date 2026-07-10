import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/core/storage/token_storage.dart';
import 'package:pos_flutter/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:pos_flutter/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:pos_flutter/features/auth/domain/entities/user_entity.dart';
import 'package:pos_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:pos_flutter/shared/providers/dio_provider.dart';

// ── Providers ──────────────────────────────────────────────────────────────

final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSourceImpl(ref.watch(dioProvider));
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    ref.watch(authRemoteDataSourceProvider),
    TokenStorage.instance,
  );
});

final authNotifierProvider =
    AsyncNotifierProvider<AuthNotifier, UserEntity?>(() => AuthNotifier());

// ── State ───────────────────────────────────────────────────────────────────

class AuthNotifier extends AsyncNotifier<UserEntity?> {
  @override
  Future<UserEntity?> build() async {
    final isLoggedIn = await ref.watch(authRepositoryProvider).isLoggedIn();
    if (!isLoggedIn) return null;

    try {
      return await ref.watch(authRepositoryProvider).getProfile();
    } catch (_) {
      return null;
    }
  }

  Future<void> login(String username, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return ref.read(authRepositoryProvider).login(username, password);
    });
  }

  Future<void> logout() async {
    state = const AsyncLoading();
    try {
      await ref.read(authRepositoryProvider).logout();
    } finally {
      state = const AsyncData(null);
    }
  }
}

// ── Helper provider ────────────────────────────────────────────────────────

final currentUserProvider = Provider<UserEntity?>((ref) {
  return ref.watch(authNotifierProvider).valueOrNull;
});

final isLoggedInProvider = Provider<bool>((ref) {
  return ref.watch(currentUserProvider) != null;
});
