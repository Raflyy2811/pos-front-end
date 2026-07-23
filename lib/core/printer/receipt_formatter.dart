import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';
import 'package:intl/intl.dart';
import 'receipt_data.dart';

class ReceiptFormatter {
  static Future<List<int>> build(ReceiptData data) async {
    final profile = await CapabilityProfile.load();
    final generator = Generator(PaperSize.mm58, profile);
    final bytes = <int>[];
    final currencyFmt = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    final dateFmt = DateFormat('dd/MM/yyyy HH:mm');

    bytes.addAll(generator.text(
      data.storeName,
      styles: const PosStyles(
          align: PosAlign.center,
          bold: true,
          height: PosTextSize.size2,
          width: PosTextSize.size2),
    ));
    bytes.addAll(generator.text(
      data.invoiceNo,
      styles: const PosStyles(align: PosAlign.center),
    ));
    bytes.addAll(generator.text(
      dateFmt.format(data.dateTime),
      styles: const PosStyles(align: PosAlign.center),
    ));
    bytes.addAll(generator.text('Kasir: ${data.cashierName}'));
    bytes.addAll(generator.hr());

    for (final item in data.items) {
      bytes.addAll(generator.text(item.name));
      bytes.addAll(generator.row([
        PosColumn(
            text: '${item.qty} x ${currencyFmt.format(item.price)}', width: 8),
        PosColumn(
          text: currencyFmt.format(item.subtotal),
          width: 4,
          styles: const PosStyles(align: PosAlign.right),
        ),
      ]));
    }

    bytes.addAll(generator.hr());
    bytes.addAll(generator.row([
      PosColumn(text: 'Subtotal', width: 6),
      PosColumn(
          text: currencyFmt.format(data.subtotal),
          width: 6,
          styles: const PosStyles(align: PosAlign.right)),
    ]));

    if (data.discount > 0) {
      bytes.addAll(generator.row([
        PosColumn(text: 'Diskon', width: 6),
        PosColumn(
            text: '-${currencyFmt.format(data.discount)}',
            width: 6,
            styles: const PosStyles(align: PosAlign.right)),
      ]));
    }
    if (data.tax > 0) {
      bytes.addAll(generator.row([
        PosColumn(text: 'Pajak', width: 6),
        PosColumn(
            text: currencyFmt.format(data.tax),
            width: 6,
            styles: const PosStyles(align: PosAlign.right)),
      ]));
    }

    bytes.addAll(generator.row([
      PosColumn(text: 'TOTAL', width: 6, styles: const PosStyles(bold: true)),
      PosColumn(
        text: currencyFmt.format(data.total),
        width: 6,
        styles: const PosStyles(align: PosAlign.right, bold: true),
      ),
    ]));

    bytes.addAll(generator.hr());
    bytes.addAll(generator.text('Bayar: ${data.paymentMethod}'));

    if (data.cashReceived != null) {
      bytes.addAll(generator.row([
        PosColumn(text: 'Tunai', width: 6),
        PosColumn(
            text: currencyFmt.format(data.cashReceived!),
            width: 6,
            styles: const PosStyles(align: PosAlign.right)),
      ]));
    }
    if (data.change != null) {
      bytes.addAll(generator.row([
        PosColumn(text: 'Kembali', width: 6),
        PosColumn(
            text: currencyFmt.format(data.change!),
            width: 6,
            styles: const PosStyles(align: PosAlign.right)),
      ]));
    }

    bytes.addAll(generator.feed(1));
    bytes.addAll(generator.text(
      'Terima kasih!',
      styles: const PosStyles(align: PosAlign.center),
    ));
    bytes.addAll(generator.feed(2));
    bytes.addAll(generator.cut());

    return bytes;
  }
}
