import '../../../../core/printer/receipt_data.dart';
import '../entities/printer_device_entity.dart';

abstract class PrinterRepository {
  List<PrinterDeviceEntity> getAvailablePrinters();
  Future<bool> printReceipt({
    required String printerName,
    required ReceiptData data,
  });
}
