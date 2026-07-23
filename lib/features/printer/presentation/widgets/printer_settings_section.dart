import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/printer_provider.dart';
import '../../../../core/printer/receipt_data.dart';
import '../../../../shared/theme/app_colors.dart';

class PrinterSettingsSection extends ConsumerWidget {
  const PrinterSettingsSection({super.key});

  Future<void> _testPrint(BuildContext context, WidgetRef ref) async {
    final dummy = ReceiptData(
      storeName: 'Toko Uji Coba',
      invoiceNo: 'TEST-0001',
      dateTime: DateTime.now(),
      cashierName: 'Admin',
      items: [
        const ReceiptItem(
            name: 'Produk Contoh', qty: 2, price: 15000, subtotal: 30000),
      ],
      subtotal: 30000,
      total: 30000,
      paymentMethod: 'CASH',
      cashReceived: 50000,
      change: 20000,
    );

    final success =
        await ref.read(printReceiptActionProvider.notifier).print(dummy);

    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(success
            ? 'Test print berhasil dikirim'
            : 'Gagal print. Cek printer terpilih.'),
        backgroundColor: success ? AppColors.success : AppColors.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final printers = ref.watch(availablePrintersProvider);
    final selectedAsync = ref.watch(selectedPrinterProvider);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Printer Struk',
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 12),
            selectedAsync.when(
              data: (selected) {
                if (printers.isEmpty) {
                  return const Text('Tidak ada printer terdeteksi di sistem.');
                }
                return DropdownButtonFormField<String>(
                  value:
                      printers.any((p) => p.name == selected) ? selected : null,
                  decoration: const InputDecoration(
                    labelText: 'Pilih Printer',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  items: printers
                      .map((p) =>
                          DropdownMenuItem(value: p.name, child: Text(p.name)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) {
                      ref.read(selectedPrinterProvider.notifier).select(val);
                    }
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('Gagal memuat printer: $e'),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.print_outlined),
                label: const Text('Test Print'),
                onPressed: () => _testPrint(context, ref),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
