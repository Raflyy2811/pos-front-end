import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/core/printer/receipt_data.dart';
import 'package:pos_flutter/core/storage/printer_config_storage.dart';
import 'package:pos_flutter/features/printer/data/datasources/windows_printer_datasource.dart';
import 'package:pos_flutter/features/printer/data/repositories/printer_repository_impl.dart';
import 'package:pos_flutter/features/printer/domain/entities/printer_device_entity.dart';

final windowsPrinterDataSourceProvider =
    Provider<WindowsPrinterDataSource>((ref) => WindowsPrinterDataSourceImpl());

final printerRepositoryProvider = Provider<PrinterRepositoryImpl>((ref) {
  return PrinterRepositoryImpl(ref.watch(windowsPrinterDataSourceProvider));
});

final availablePrintersProvider = Provider<List<PrinterDeviceEntity>>((ref) {
  return ref.watch(printerRepositoryProvider).getAvailablePrinters();
});

final selectedPrinterProvider =
    AsyncNotifierProvider<SelectedPrinterNotifier, String?>(
  SelectedPrinterNotifier.new,
);

class SelectedPrinterNotifier extends AsyncNotifier<String?> {
  @override
  Future<String?> build() async {
    return PrinterConfigStorage.instance.getDefaultPrinter();
  }

  Future<void> select(String printerName) async {
    await PrinterConfigStorage.instance.setDefaultPrinter(printerName);
    state = AsyncValue.data(printerName);
  }
}

final printReceiptActionProvider =
    AsyncNotifierProvider<PrintReceiptNotifier, void>(PrintReceiptNotifier.new);

class PrintReceiptNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  /// Return true jika sukses, false jika gagal.
  Future<bool> print(ReceiptData data) async {
    final printerName = ref.read(selectedPrinterProvider).valueOrNull;
    if (printerName == null) return false;

    state = const AsyncValue.loading();
    final result = await AsyncValue.guard(
      () => ref.read(printerRepositoryProvider).printReceipt(
            printerName: printerName,
            data: data,
          ),
    );
    state = result.hasError
        ? AsyncValue.error(result.error!, result.stackTrace!)
        : const AsyncValue.data(null);

    return result.valueOrNull ?? false;
  }
}
