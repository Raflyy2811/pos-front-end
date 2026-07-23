import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:win32/win32.dart';
import '../../domain/entities/printer_device_entity.dart';

abstract class WindowsPrinterDataSource {
  List<PrinterDeviceEntity> listPrinters();
  bool sendRawBytes(String printerName, List<int> bytes);
}

class WindowsPrinterDataSourceImpl implements WindowsPrinterDataSource {
  @override
  List<PrinterDeviceEntity> listPrinters() {
    final printers = <PrinterDeviceEntity>[];
    final pcbNeeded = calloc<DWORD>();
    final pcReturned = calloc<DWORD>();

    try {
      // Panggilan pertama: ukur buffer yang dibutuhkan
      EnumPrinters(
        PRINTER_ENUM_LOCAL | PRINTER_ENUM_CONNECTIONS,
        nullptr,
        1,
        nullptr,
        0,
        pcbNeeded,
        pcReturned,
      );

      if (pcbNeeded.value == 0) return printers;

      final buffer = calloc<Uint8>(pcbNeeded.value);
      try {
        final ok = EnumPrinters(
          PRINTER_ENUM_LOCAL | PRINTER_ENUM_CONNECTIONS,
          nullptr,
          1,
          buffer.cast(),
          pcbNeeded.value,
          pcbNeeded,
          pcReturned,
        );

        if (ok != 0) {
          final infoList = buffer.cast<PRINTER_INFO_1>();
          for (var i = 0; i < pcReturned.value; i++) {
            final info = infoList[i];
            final name = info.pName.toDartString();
            printers.add(PrinterDeviceEntity(name: name));
          }
        }
      } finally {
        calloc.free(buffer);
      }
    } finally {
      calloc.free(pcbNeeded);
      calloc.free(pcReturned);
    }

    return printers;
  }

  @override
  bool sendRawBytes(String printerName, List<int> bytes) {
    final printerNamePtr = printerName.toNativeUtf16();
    final hPrinter = calloc<HANDLE>();

    try {
      final opened = OpenPrinter(printerNamePtr, hPrinter, nullptr);
      if (opened == 0) return false;

      final docNamePtr = 'Struk Transaksi'.toNativeUtf16();
      final dataTypePtr = 'RAW'.toNativeUtf16();

      final docInfo = calloc<DOC_INFO_1>();
      docInfo.ref.pDocName = docNamePtr;
      docInfo.ref.pOutputFile = nullptr;
      docInfo.ref.pDatatype = dataTypePtr;

      try {
        final jobId = StartDocPrinter(hPrinter.value, 1, docInfo.cast());
        if (jobId == 0) return false;

        StartPagePrinter(hPrinter.value);

        final dataPtr = calloc<Uint8>(bytes.length);
        try {
          for (var i = 0; i < bytes.length; i++) {
            dataPtr[i] = bytes[i];
          }
          final written = calloc<DWORD>();
          try {
            WritePrinter(hPrinter.value, dataPtr.cast(), bytes.length, written);
          } finally {
            calloc.free(written);
          }
        } finally {
          calloc.free(dataPtr);
        }

        EndPagePrinter(hPrinter.value);
        EndDocPrinter(hPrinter.value);
      } finally {
        calloc.free(docNamePtr);
        calloc.free(dataTypePtr);
        calloc.free(docInfo);
      }

      ClosePrinter(hPrinter.value);
      return true;
    } finally {
      calloc.free(printerNamePtr);
      calloc.free(hPrinter);
    }
  }
}
