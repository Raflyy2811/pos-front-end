import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/core/utils/currency_formatter.dart';
import 'package:pos_flutter/core/utils/date_formatter.dart';
import 'package:pos_flutter/features/auth/presentation/providers/auth_provider.dart';
import 'package:pos_flutter/features/pos/data/models/cart_item_model.dart';
import 'package:pos_flutter/features/pos/presentation/utils/receipt_mapper.dart';
import 'package:pos_flutter/features/printer/presentation/providers/printer_provider.dart';
import 'package:pos_flutter/shared/theme/app_colors.dart';

class ReceiptDialog extends ConsumerStatefulWidget {
  final TransactionResponseModel transaction;
  final double paidAmount;
  final double changeAmount;

  const ReceiptDialog({
    super.key,
    required this.transaction,
    required this.paidAmount,
    required this.changeAmount,
  });

  @override
  ConsumerState<ReceiptDialog> createState() => _ReceiptDialogState();
}

class _ReceiptDialogState extends ConsumerState<ReceiptDialog> {
  bool _hasAutoPrinted = false;
  bool _isPrinting = false;

  @override
  void initState() {
    super.initState();
    // Auto-print begitu dialog struk muncul, setelah frame pertama selesai render.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handlePrint(isAuto: true);
    });
  }

  Future<void> _handlePrint({bool isAuto = false}) async {
    final selectedPrinter = ref.read(selectedPrinterProvider).valueOrNull;

    if (selectedPrinter == null) {
      if (!isAuto && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Printer belum dipilih. Atur di menu Pengaturan.'),
          ),
        );
      }
      return;
    }

    if (isAuto) {
      if (_hasAutoPrinted) return;
      _hasAutoPrinted = true;
    }

    if (mounted) setState(() => _isPrinting = true);

    final storeName = ref.read(currentUserProvider)?.branchName ?? 'Toko Saya';
    final receiptData = widget.transaction.toReceiptData(storeName: storeName);

    final success =
        await ref.read(printReceiptActionProvider.notifier).print(receiptData);

    if (!mounted) return;
    setState(() => _isPrinting = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text(success ? 'Struk berhasil dicetak' : 'Gagal mencetak struk'),
        backgroundColor: success ? AppColors.success : AppColors.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final transaction = widget.transaction;
    final paidAmount = widget.paidAmount;
    final changeAmount = widget.changeAmount;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SizedBox(
        width: 380,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Success icon
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle_rounded,
                    color: AppColors.success, size: 36),
              ),
              const SizedBox(height: 12),
              const Text('Transaksi Berhasil!',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(
                transaction.invoiceNo,
                style: const TextStyle(
                    color: AppColors.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 20),

              // Receipt content
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.receiptBackground,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    // Header
                    const Text('POS SYSTEM',
                        style: TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 14)),
                    Text(
                      DateFormatter.formatInvoice(
                          DateTime.parse(transaction.createdAt).toLocal()),
                      style: const TextStyle(
                          fontSize: 11, color: AppColors.textSecondary),
                    ),
                    const Divider(height: 16),

                    // Items
                    ...transaction.items.map((item) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item.productName,
                                        style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500)),
                                    Text(
                                      '${item.qty} x ${CurrencyFormatter.format(item.unitPrice)}',
                                      style: const TextStyle(
                                          fontSize: 11,
                                          color: AppColors.textSecondary),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                CurrencyFormatter.format(item.subtotal),
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        )),

                    const Divider(height: 16),

                    // Totals
                    _ReceiptRow('Subtotal',
                        CurrencyFormatter.format(transaction.subtotal)),
                    if (transaction.discountAmount > 0)
                      _ReceiptRow('Diskon',
                          '- ${CurrencyFormatter.format(transaction.discountAmount)}'),
                    const Divider(height: 10),
                    _ReceiptRow(
                      'TOTAL',
                      CurrencyFormatter.format(transaction.totalAmount),
                      bold: true,
                    ),
                    const SizedBox(height: 4),
                    _ReceiptRow('Bayar', CurrencyFormatter.format(paidAmount)),
                    _ReceiptRow(
                      'Kembalian',
                      CurrencyFormatter.format(changeAmount),
                      valueColor: AppColors.success,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Print status indicator
              if (_isPrinting)
                const Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      SizedBox(width: 8),
                      Text('Mencetak struk...',
                          style: TextStyle(
                              fontSize: 12, color: AppColors.textSecondary)),
                    ],
                  ),
                ),

              // Actions
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _isPrinting ? null : () => _handlePrint(),
                      icon: const Icon(Icons.print_outlined, size: 16),
                      label: const Text('Cetak Ulang'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.receipt_outlined, size: 16),
                      label: const Text('Tutup'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.add_shopping_cart, size: 16),
                  label: const Text('Transaksi Baru'),
                  style: FilledButton.styleFrom(
                      backgroundColor: AppColors.success),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReceiptRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  final Color? valueColor;

  const _ReceiptRow(this.label, this.value,
      {this.bold = false, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: bold ? FontWeight.w700 : FontWeight.normal)),
          Text(value,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: bold ? FontWeight.w700 : FontWeight.normal,
                  color: valueColor)),
        ],
      ),
    );
  }
}
