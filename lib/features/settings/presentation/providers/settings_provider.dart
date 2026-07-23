import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/features/settings/data/datasources/settings_remote_datasource.dart';
import 'package:pos_flutter/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:pos_flutter/shared/providers/dio_provider.dart';

final settingsRemoteDataSourceProvider =
    Provider<SettingsRemoteDataSource>((ref) {
  return SettingsRemoteDataSourceImpl(ref.watch(dioProvider));
});

final settingsRepositoryProvider = Provider<SettingsRepositoryImpl>((ref) {
  return SettingsRepositoryImpl(ref.watch(settingsRemoteDataSourceProvider));
});

/// Action provider untuk ganti password.
/// Return: null jika sukses, String (pesan error) jika gagal.
final changePasswordActionProvider =
    AsyncNotifierProvider<ChangePasswordNotifier, void>(
  ChangePasswordNotifier.new,
);

class ChangePasswordNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  /// Return null jika sukses, atau pesan error (String) jika gagal.
  Future<String?> submit({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(settingsRepositoryProvider).changePassword(
            currentPassword: currentPassword,
            newPassword: newPassword,
            confirmPassword: confirmPassword,
          );
      state = const AsyncValue.data(null);
      return null;
    } on DioException catch (e, st) {
      state = AsyncValue.error(e, st);
      final message = e.response?.data is Map
          ? (e.response?.data['message'] as String?)
          : null;
      return message ?? 'Gagal mengubah password. Periksa koneksi Anda.';
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return 'Terjadi kesalahan tidak terduga.';
    }
  }
}
