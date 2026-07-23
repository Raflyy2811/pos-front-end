import '../../../../core/printer/receipt_data.dart';
import '../../../../core/printer/receipt_formatter.dart';
import '../../domain/entities/printer_device_entity.dart';
import '../../domain/repositories/printer_repository.dart';
import '../datasources/windows_printer_datasource.dart';

class PrinterRepositoryImpl implements PrinterRepository {
  final WindowsPrinterDataSource datasource;
  PrinterRepositoryImpl(this.datasource);

  @override
  List<PrinterDeviceEntity> getAvailablePrinters() {
    return datasource.listPrinters();
  }

  @override
  Future<bool> printReceipt({
    required String printerName,
    required ReceiptData data,
  }) async {
    final bytes = await ReceiptFormatter.build(data);
    return datasource.sendRawBytes(printerName, bytes);
  }
}
