import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/core/utils/currency_formatter.dart';
import 'package:pos_flutter/features/pos/domain/entities/cart_entity.dart';
import 'package:pos_flutter/features/pos/presentation/providers/cart_provider.dart';
import 'package:pos_flutter/features/pos/presentation/providers/pos_provider.dart';
import 'package:pos_flutter/features/pos/presentation/widgets/numpad_widget.dart';
import 'package:pos_flutter/features/pos/presentation/widgets/receipt_dialog.dart';
import 'package:pos_flutter/shared/theme/app_colors.dart';

class PaymentDialog extends ConsumerStatefulWidget {
  final CartSummary cart;

  const PaymentDialog({super.key, required this.cart});

  @override
  ConsumerState<PaymentDialog> createState() => _PaymentDialogState();
}

class _PaymentDialogState extends ConsumerState<PaymentDialog> {
  String _paymentMethod = 'CASH';
  double _paidAmount = 0;
  bool _isLoading = false;

  double get _change =>
      (_paidAmount - widget.cart.totalAmount).clamp(0, double.infinity);

  bool get _isValid => _paidAmount >= widget.cart.totalAmount;

  final _methods = [
    {'value': 'CASH', 'label': 'Tunai', 'icon': Icons.money_rounded},
    {'value': 'QRIS', 'label': 'QRIS', 'icon': Icons.qr_code_rounded},
    {
      'value': 'DEBIT_CARD',
      'label': 'Debit',
      'icon': Icons.credit_card_rounded
    },
    {
      'value': 'TRANSFER',
      'label': 'Transfer',
      'icon': Icons.account_balance_rounded
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SizedBox(
        width: 600,
        child: Row(
          children: [
            // Left: Payment info
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Pembayaran',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 20),

                    // Total
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: AppColors.primary.withValues(alpha: 0.2)),
                      ),
                      child: Column(
                        children: [
                          const Text('Total Pembayaran',
                              style: TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 13)),
                          const SizedBox(height: 4),
                          Text(
                            CurrencyFormatter.format(widget.cart.totalAmount),
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Metode pembayaran
                    const Text('Metode Pembayaran',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 13)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _methods.map((m) {
                        final isSelected = _paymentMethod == m['value'];
                        return InkWell(
                          onTap: () => setState(
                              () => _paymentMethod = m['value'] as String),
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color:
                                  isSelected ? AppColors.primary : Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.border,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(m['icon'] as IconData,
                                    size: 16,
                                    color: isSelected
                                        ? Colors.white
                                        : AppColors.textSecondary),
                                const SizedBox(width: 6),
                                Text(
                                  m['label'] as String,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: isSelected
                                        ? Colors.white
                                        : AppColors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),

                    // Jumlah bayar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Jumlah Bayar',
                            style: TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 13)),
                        TextButton(
                          onPressed: () => setState(
                              () => _paidAmount = widget.cart.totalAmount),
                          child: const Text('Uang Pas'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _paidAmount == 0
                                  ? 'Masukkan nominal...'
                                  : CurrencyFormatter.format(_paidAmount),
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: _paidAmount == 0
                                    ? AppColors.textHint
                                    : AppColors.textPrimary,
                              ),
                            ),
                            Icon(Icons.edit_outlined,
                                size: 16, color: AppColors.textHint),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Kembalian
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: _isValid
                            ? AppColors.success.withValues(alpha: 0.05)
                            : AppColors.error.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: _isValid
                              ? AppColors.success.withValues(alpha: 0.3)
                              : AppColors.error.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _isValid ? 'Kembalian' : 'Kurang',
                            style: TextStyle(
                              color: _isValid
                                  ? AppColors.success
                                  : AppColors.error,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            _isValid
                                ? CurrencyFormatter.format(_change)
                                : CurrencyFormatter.format(
                                    widget.cart.totalAmount - _paidAmount),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: _isValid
                                  ? AppColors.success
                                  : AppColors.error,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Action buttons
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _isLoading
                                ? null
                                : () => Navigator.pop(context),
                            child: const Text('Batal'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: FilledButton(
                            onPressed: (_isValid && !_isLoading)
                                ? _processPayment
                                : null,
                            style: FilledButton.styleFrom(
                                backgroundColor: AppColors.success),
                            child: _isLoading
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                        color: Colors.white, strokeWidth: 2))
                                : const Text('Proses Pembayaran',
                                    style:
                                        TextStyle(fontWeight: FontWeight.w600)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Right: Numpad
            Container(
              width: 240,
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: NumpadWidget(
                label: 'Nominal Bayar',
                initialValue: _paidAmount,
                onConfirm: (val) => setState(() => _paidAmount = val),
                onCancel: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _processPayment() async {
    setState(() => _isLoading = true);
    try {
      final result = await ref.read(createTransactionProvider.notifier).submit(
            cart: widget.cart,
            paymentMethod: _paymentMethod,
            paidAmount: _paidAmount,
          );

      if (!mounted) return;

      if (result != null) {
        ref.read(cartProvider.notifier).clearCart();
        Navigator.pop(context);
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (ctx) => ReceiptDialog(
            transaction: result,
            paidAmount: _paidAmount,
            changeAmount: _change,
          ),
        );
      } else {
        final errorState = ref.read(createTransactionProvider);
        _showError(errorState.error?.toString() ?? 'Transaksi gagal');
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
