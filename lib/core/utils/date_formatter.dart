import 'package:intl/intl.dart';

class DateFormatter {
  static final _dateFormatter = DateFormat('dd MMM yyyy', 'id_ID');
  static final _dateTimeFormatter = DateFormat('dd MMM yyyy, HH:mm', 'id_ID');
  static final _timeFormatter = DateFormat('HH:mm', 'id_ID');
  static final _invoiceFormatter = DateFormat('dd/MM/yyyy HH:mm');

  static String formatDate(DateTime date) => _dateFormatter.format(date);
  static String formatDateTime(DateTime date) =>
      _dateTimeFormatter.format(date);
  static String formatTime(DateTime date) => _timeFormatter.format(date);
  static String formatInvoice(DateTime date) => _invoiceFormatter.format(date);

  static String formatRelative(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 1) return 'Baru saja';
    if (diff.inMinutes < 60) return '${diff.inMinutes} menit lalu';
    if (diff.inHours < 24) return '${diff.inHours} jam lalu';
    if (diff.inDays < 7) return '${diff.inDays} hari lalu';
    return formatDate(date);
  }
}
