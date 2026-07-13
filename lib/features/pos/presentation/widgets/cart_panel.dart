import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/core/utils/currency_formatter.dart';
import 'package:pos_flutter/features/pos/domain/entities/cart_entity.dart';
import 'package:pos_flutter/features/pos/presentation/providers/cart_provider.dart';
import 'package:pos_flutter/features/pos/presentation/widgets/numpad_widget.dart';
import 'package:pos_flutter/features/pos/presentation/widgets/payment_dialog.dart';
import 'package:pos_flutter/shared/theme/app_colors.dart';

class CartPanel extends ConsumerWidget {
  const CartPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);

    return Container(
      color: Colors.white,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.border)),
            ),
            child: Row(
              children: [
                const Icon(Icons.shopping_cart_outlined,
                    color: AppColors.primary, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Keranjang (${cart.totalItems} item)',
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 14),
                ),
                const Spacer(),
                if (!cart.isEmpty)
                  TextButton.icon(
                    onPressed: () => _confirmClear(context, ref),
                    icon: const Icon(Icons.delete_outline, size: 16),
                    label: const Text('Kosongkan'),
                    style: TextButton.styleFrom(
                        foregroundColor: AppColors.error,
                        padding: const EdgeInsets.symmetric(horizontal: 8)),
                  ),
              ],
            ),
          ),

          // Cart items
          Expanded(
            child: cart.isEmpty
                ? const _EmptyCart()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final item = cart.items[index];
                      return _CartItemTile(item: item);
                    },
                  ),
          ),

          // Summary & Payment
          if (!cart.isEmpty) _CartSummaryPanel(cart: cart),
        ],
      ),
    );
  }

  void _confirmClear(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Kosongkan Keranjang'),
        content: const Text('Yakin ingin menghapus semua item?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () {
              ref.read(cartProvider.notifier).clearCart();
              Navigator.pop(ctx);
            },
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}

class _CartItemTile extends ConsumerWidget {
  final CartItem item;

  const _CartItemTile({required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Row(
        children: [
          // Product info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.productName,
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w500),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  CurrencyFormatter.format(item.unitPrice),
                  style: const TextStyle(
                      fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),

          // Qty control
          Row(
            children: [
              _QtyButton(
                icon: Icons.remove,
                onTap: () => ref
                    .read(cartProvider.notifier)
                    .updateQty(item.productId, item.qty - 1),
              ),
              InkWell(
                onTap: () => _showNumpad(context, ref),
                child: Container(
                  width: 40,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    '${item.qty}',
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              _QtyButton(
                icon: Icons.add,
                onTap: () => ref
                    .read(cartProvider.notifier)
                    .updateQty(item.productId, item.qty + 1),
                disabled: item.qty >= item.maxStock,
              ),
            ],
          ),

          const SizedBox(width: 8),

          // Subtotal
          SizedBox(
            width: 80,
            child: Text(
              CurrencyFormatter.format(item.subtotal),
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              textAlign: TextAlign.right,
            ),
          ),

          // Delete
          IconButton(
            icon: const Icon(Icons.close, size: 16),
            color: AppColors.textHint,
            onPressed: () =>
                ref.read(cartProvider.notifier).removeItem(item.productId),
            visualDensity: VisualDensity.compact,
          ),
        ],
      ),
    );
  }

  void _showNumpad(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: NumpadWidget(
          label: 'Qty: ${item.productName}',
          initialValue: item.qty.toDouble(),
          onConfirm: (val) {
            ref
                .read(cartProvider.notifier)
                .updateQty(item.productId, val.toInt());
            Navigator.pop(ctx);
          },
          onCancel: () => Navigator.pop(ctx),
        ),
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool disabled;

  const _QtyButton({
    required this.icon,
    required this.onTap,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: disabled ? null : onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: disabled
              ? AppColors.border
              : AppColors.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(
          icon,
          size: 16,
          color: disabled ? AppColors.textHint : AppColors.primary,
        ),
      ),
    );
  }
}

class _CartSummaryPanel extends ConsumerWidget {
  final CartSummary cart;

  const _CartSummaryPanel({required this.cart});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
        color: Colors.white,
      ),
      child: Column(
        children: [
          // Subtotal
          _SummaryRow(
              label: 'Subtotal',
              value: CurrencyFormatter.format(cart.subtotal)),
          if (cart.discountAmount > 0)
            _SummaryRow(
              label: 'Diskon',
              value: '- ${CurrencyFormatter.format(cart.discountAmount)}',
              valueColor: AppColors.success,
            ),
          if (cart.taxAmount > 0)
            _SummaryRow(
                label: 'Pajak',
                value: CurrencyFormatter.format(cart.taxAmount)),

          const Divider(height: 16),

          // Total
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('TOTAL',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              Text(
                CurrencyFormatter.format(cart.totalAmount),
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Bayar button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: FilledButton.icon(
              onPressed: () => _showPayment(context, ref, cart),
              icon: const Icon(Icons.payments_outlined),
              label:
                  Text('Bayar ${CurrencyFormatter.format(cart.totalAmount)}'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.success,
                textStyle:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showPayment(BuildContext context, WidgetRef ref, CartSummary cart) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => PaymentDialog(cart: cart),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 13, color: AppColors.textSecondary)),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: valueColor ?? AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined,
              size: 48, color: AppColors.textHint),
          const SizedBox(height: 12),
          const Text('Keranjang kosong',
              style: TextStyle(color: AppColors.textHint, fontSize: 13)),
          const SizedBox(height: 4),
          const Text('Klik produk untuk menambahkan',
              style: TextStyle(color: AppColors.textHint, fontSize: 12)),
        ],
      ),
    );
  }
}
