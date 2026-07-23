import 'package:flutter/material.dart';
import 'package:pos_flutter/core/utils/currency_formatter.dart';
import 'package:pos_flutter/features/products/data/models/product_model.dart';
import 'package:pos_flutter/shared/theme/app_colors.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onToggleActive;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.onEdit,
    this.onToggleActive,
  });

  Color _parseColor(String? hex) {
    if (hex == null) return AppColors.primary;
    try {
      return Color(int.parse(hex.replaceFirst('#', '0xFF')));
    } catch (_) {
      return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLowStock = product.stock <= product.minStock && product.stock > 0;
    final isOutOfStock = product.stock <= 0;
    final catColor = _parseColor(product.category?.color);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Opacity(
          opacity: product.isActive ? 1.0 : 0.5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Category color bar + icon
              Container(
                height: 80,
                width: double.infinity,
                color: catColor.withValues(alpha: 0.1),
                child: Stack(
                  children: [
                    Center(
                      child: Text(
                        product.category?.icon ?? '📦',
                        style: const TextStyle(fontSize: 36),
                      ),
                    ),
                    // Status badge
                    Positioned(
                      top: 8,
                      right: 8,
                      child: _StatusBadge(
                        isOutOfStock: isOutOfStock,
                        isLowStock: isLowStock,
                        isActive: product.isActive,
                      ),
                    ),
                  ],
                ),
              ),

              // Info
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SKU
                    Text(
                      product.sku,
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.textHint,
                        fontFamily: 'monospace',
                      ),
                    ),
                    const SizedBox(height: 2),

                    // Name
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),

                    // Category chip
                    if (product.category != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: catColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          product.category!.name,
                          style: TextStyle(
                            fontSize: 10,
                            color: catColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    const SizedBox(height: 8),

                    // Price
                    Text(
                      CurrencyFormatter.format(product.price),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),

                    // Stock
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Stok: ${product.stock} ${product.unit}',
                          style: TextStyle(
                            fontSize: 11,
                            color: isOutOfStock
                                ? AppColors.error
                                : isLowStock
                                    ? AppColors.warning
                                    : AppColors.textSecondary,
                            fontWeight: isLowStock || isOutOfStock
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),

                        // Action buttons
                        Row(
                          children: [
                            if (onEdit != null)
                              _IconBtn(
                                icon: Icons.edit_outlined,
                                color: AppColors.info,
                                onTap: onEdit!,
                                tooltip: 'Edit',
                              ),
                            if (onToggleActive != null)
                              _IconBtn(
                                icon: product.isActive
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: product.isActive
                                    ? AppColors.success
                                    : AppColors.textHint,
                                onTap: onToggleActive!,
                                tooltip: product.isActive
                                    ? 'Nonaktifkan'
                                    : 'Aktifkan',
                              ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final bool isOutOfStock;
  final bool isLowStock;
  final bool isActive;

  const _StatusBadge({
    required this.isOutOfStock,
    required this.isLowStock,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    if (!isActive) {
      return _Badge(label: 'Nonaktif', color: AppColors.textSecondary);
    }
    if (isOutOfStock) {
      return _Badge(label: 'Habis', color: AppColors.error);
    }
    if (isLowStock) {
      return _Badge(label: 'Stok Rendah', color: AppColors.warning);
    }
    return const SizedBox.shrink();
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;

  const _Badge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: const TextStyle(
            color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final String tooltip;

  const _IconBtn({
    required this.icon,
    required this.color,
    required this.onTap,
    required this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Icon(icon, size: 16, color: color),
        ),
      ),
    );
  }
}
