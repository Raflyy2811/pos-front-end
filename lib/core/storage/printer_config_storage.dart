import 'package:shared_preferences/shared_preferences.dart';

class PrinterConfigStorage {
  PrinterConfigStorage._();
  static final PrinterConfigStorage instance = PrinterConfigStorage._();

  static const _key = 'default_printer_name';

  Future<String?> getDefaultPrinter() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key);
  }

  Future<void> setDefaultPrinter(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, name);
  }
}
