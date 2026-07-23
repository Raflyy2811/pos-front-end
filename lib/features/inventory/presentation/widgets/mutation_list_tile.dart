import 'package:flutter/material.dart';
import 'package:pos_flutter/core/utils/date_formatter.dart';
import 'package:pos_flutter/features/inventory/data/models/inventory_model.dart';
import 'package:pos_flutter/shared/theme/app_colors.dart';

class MutationListTile extends StatelessWidget {
  final StockMutationModel mutation;

  const MutationListTile({super.key, required this.mutation});

  @override
  Widget build(BuildContext context) {
    final config = _getMutationConfig(mutation.type);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: config.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(config.icon, color: config.color, size: 20),
          ),
          const SizedBox(width: 12),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      mutation.product?.name ?? '-',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _TypeBadge(type: mutation.type, config: config),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  mutation.notes ?? config.label,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  DateFormatter.formatDateTime(
                      DateTime.parse(mutation.createdAt).toLocal()),
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textHint,
                  ),
                ),
              ],
            ),
          ),

          // Qty change
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Icon(
                    mutation.qtyAfter >= mutation.qtyBefore
                        ? Icons.arrow_upward_rounded
                        : Icons.arrow_downward_rounded,
                    size: 14,
                    color: config.color,
                  ),
                  Text(
                    '${mutation.qty} ${mutation.product?.unit ?? "pcs"}',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: config.color,
                    ),
                  ),
                ],
              ),
              Text(
                '${mutation.qtyBefore} → ${mutation.qtyAfter}',
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  _MutationConfig _getMutationConfig(String type) {
    switch (type) {
      case 'IN':
        return _MutationConfig(
          icon: Icons.add_circle_outline_rounded,
          color: AppColors.success,
          label: 'Stok masuk',
        );
      case 'OUT':
        return _MutationConfig(
          icon: Icons.remove_circle_outline_rounded,
          color: AppColors.error,
          label: 'Stok keluar',
        );
      case 'ADJUSTMENT':
        return _MutationConfig(
          icon: Icons.tune_rounded,
          color: AppColors.info,
          label: 'Penyesuaian stok',
        );
      case 'VOID_RETURN':
        return _MutationConfig(
          icon: Icons.replay_rounded,
          color: AppColors.warning,
          label: 'Void transaksi',
        );
      default:
        return _MutationConfig(
          icon: Icons.swap_horiz_rounded,
          color: AppColors.textSecondary,
          label: type,
        );
    }
  }
}

class _MutationConfig {
  final IconData icon;
  final Color color;
  final String label;

  const _MutationConfig({
    required this.icon,
    required this.color,
    required this.label,
  });
}

class _TypeBadge extends StatelessWidget {
  final String type;
  final _MutationConfig config;

  const _TypeBadge({required this.type, required this.config});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: config.color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        type,
        style: TextStyle(
          fontSize: 10,
          color: config.color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
