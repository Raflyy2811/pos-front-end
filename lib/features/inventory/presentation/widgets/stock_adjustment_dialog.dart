import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/features/inventory/data/models/inventory_model.dart';
import 'package:pos_flutter/features/inventory/presentation/providers/inventory_provider.dart';
import 'package:pos_flutter/features/pos/presentation/widgets/numpad_widget.dart';
import 'package:pos_flutter/shared/theme/app_colors.dart';

class StockAdjustmentDialog extends ConsumerStatefulWidget {
  final LowStockProductModel? product;
  final String? productId;
  final String? productName;
  final int? currentStock;
  final String? unit;

  const StockAdjustmentDialog({
    super.key,
    this.product,
    this.productId,
    this.productName,
    this.currentStock,
    this.unit,
  });

  @override
  ConsumerState<StockAdjustmentDialog> createState() =>
      _StockAdjustmentDialogState();
}

class _StockAdjustmentDialogState extends ConsumerState<StockAdjustmentDialog> {
  String _type = 'IN';
  double _qty = 0;
  final _notesController = TextEditingController();
  bool _isLoading = false;

  String get _productId => widget.product?.id ?? widget.productId ?? '';
  String get _productName => widget.product?.name ?? widget.productName ?? '';
  int get _currentStock => widget.product?.stock ?? widget.currentStock ?? 0;
  String get _unit => widget.product?.unit ?? widget.unit ?? 'pcs';

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  int get _estimatedResult {
    final qty = _qty.toInt();
    switch (_type) {
      case 'IN':
        return _currentStock + qty;
      case 'OUT':
        return (_currentStock - qty).clamp(0, 999999);
      case 'ADJUSTMENT':
        return qty;
      default:
        return _currentStock;
    }
  }

  Future<void> _submit() async {
    if (_qty <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Jumlah harus lebih dari 0'),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (_type == 'OUT' && _qty.toInt() > _currentStock) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text('Stok tidak cukup. Stok tersedia: $_currentStock $_unit'),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final result = await ref.read(adjustStockProvider.notifier).adjust(
            productId: _productId,
            type: _type,
            qty: _qty.toInt(),
            notes: _notesController.text.trim().isEmpty
                ? null
                : _notesController.text.trim(),
          );

      if (!mounted) return;

      if (result != null) {
        Navigator.pop(context, true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                'Stok ${_productName} berhasil diperbarui: ${result.product.stock} $_unit'),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        final error = ref.read(adjustStockProvider).error;
        _showError(error?.toString() ?? 'Gagal mengubah stok');
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SizedBox(
        width: 560,
        child: Row(
          children: [
            // Left: form
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Penyesuaian Stok',
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _productName,
                      style: const TextStyle(
                          color: AppColors.textSecondary, fontSize: 13),
                    ),
                    const SizedBox(height: 16),

                    // Current stock
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Stok saat ini',
                              style: TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textSecondary)),
                          Text(
                            '$_currentStock $_unit',
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Type selector
                    const Text('Tipe Penyesuaian',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 13)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _TypeButton(
                          label: 'Masuk',
                          icon: Icons.add_circle_outline_rounded,
                          value: 'IN',
                          selected: _type,
                          color: AppColors.success,
                          onTap: () => setState(() => _type = 'IN'),
                        ),
                        const SizedBox(width: 8),
                        _TypeButton(
                          label: 'Keluar',
                          icon: Icons.remove_circle_outline_rounded,
                          value: 'OUT',
                          selected: _type,
                          color: AppColors.error,
                          onTap: () => setState(() => _type = 'OUT'),
                        ),
                        const SizedBox(width: 8),
                        _TypeButton(
                          label: 'Koreksi',
                          icon: Icons.tune_rounded,
                          value: 'ADJUSTMENT',
                          selected: _type,
                          color: AppColors.info,
                          onTap: () => setState(() => _type = 'ADJUSTMENT'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Estimasi hasil
                    if (_qty > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: AppColors.primary.withValues(alpha: 0.2)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Stok setelah',
                                style: TextStyle(
                                    fontSize: 13,
                                    color: AppColors.textSecondary)),
                            Text(
                              '$_estimatedResult $_unit',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 16),

                    // Notes
                    const Text('Catatan (opsional)',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 13)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _notesController,
                      maxLines: 2,
                      decoration: InputDecoration(
                        hintText: 'Contoh: Restock dari supplier',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                        contentPadding: const EdgeInsets.all(12),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Actions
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
                            onPressed:
                                (_isLoading || _qty <= 0) ? null : _submit,
                            style: FilledButton.styleFrom(
                              backgroundColor: _type == 'IN'
                                  ? AppColors.success
                                  : _type == 'OUT'
                                      ? AppColors.error
                                      : AppColors.info,
                            ),
                            child: _isLoading
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                        color: Colors.white, strokeWidth: 2))
                                : Text(_type == 'ADJUSTMENT'
                                    ? 'Set Stok ke ${_qty.toInt()}'
                                    : 'Simpan'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Right: numpad
            Container(
              width: 220,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: NumpadWidget(
                label: _type == 'ADJUSTMENT'
                    ? 'Set stok ke'
                    : _type == 'IN'
                        ? 'Jumlah masuk'
                        : 'Jumlah keluar',
                initialValue: _qty,
                onConfirm: (val) => setState(() => _qty = val),
                onCancel: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TypeButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final String value;
  final String selected;
  final Color color;
  final VoidCallback onTap;

  const _TypeButton({
    required this.label,
    required this.icon,
    required this.value,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selected == value;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? color : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: isSelected ? color : AppColors.border),
          ),
          child: Column(
            children: [
              Icon(icon, size: 20, color: isSelected ? Colors.white : color),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
