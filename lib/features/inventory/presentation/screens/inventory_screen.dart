import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/core/utils/date_formatter.dart';
import 'package:pos_flutter/features/auth/presentation/providers/auth_provider.dart';
import 'package:pos_flutter/features/inventory/data/models/inventory_model.dart';
import 'package:pos_flutter/features/inventory/presentation/providers/inventory_provider.dart';
import 'package:pos_flutter/features/inventory/presentation/widgets/mutation_list_tile.dart';
import 'package:pos_flutter/features/inventory/presentation/widgets/stock_adjustment_dialog.dart';
import 'package:pos_flutter/features/inventory/presentation/widgets/stock_summary_card.dart';
import 'package:pos_flutter/shared/theme/app_colors.dart';

class InventoryScreen extends ConsumerStatefulWidget {
  const InventoryScreen({super.key});

  @override
  ConsumerState<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends ConsumerState<InventoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final canManage = user?.canManageProducts ?? false;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // ── Top bar ──────────────────────────────────────────────
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('Inventori',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700)),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.refresh_rounded),
                      tooltip: 'Refresh',
                      onPressed: () {
                        ref.read(stockSummaryProvider.notifier).refresh();
                        ref.read(stockMutationsProvider.notifier).refresh();
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TabBar(
                  controller: _tabController,
                  labelStyle: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 13),
                  unselectedLabelStyle: const TextStyle(fontSize: 13),
                  labelColor: AppColors.primary,
                  unselectedLabelColor: AppColors.textSecondary,
                  indicatorColor: AppColors.primary,
                  tabs: const [
                    Tab(text: 'Ringkasan Stok'),
                    Tab(text: 'Riwayat Mutasi'),
                  ],
                ),
              ],
            ),
          ),

          // ── Tab content ───────────────────────────────────────────
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _StockSummaryTab(canManage: canManage),
                const _MutationHistoryTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Tab 1: Stock Summary ───────────────────────────────────────────────────

class _StockSummaryTab extends ConsumerWidget {
  final bool canManage;

  const _StockSummaryTab({required this.canManage});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryAsync = ref.watch(stockSummaryProvider);

    return summaryAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppColors.error),
            const SizedBox(height: 12),
            Text(err.toString(),
                style: const TextStyle(color: AppColors.error)),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () =>
                  ref.read(stockSummaryProvider.notifier).refresh(),
              child: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
      data: (summary) => SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary cards
            StockSummaryCards(summary: summary),
            const SizedBox(height: 20),

            // Low stock products
            if (summary.lowStockProducts.isNotEmpty) ...[
              Row(
                children: [
                  const Icon(Icons.warning_amber_rounded,
                      color: AppColors.warning, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    'Produk Perlu Restock (${summary.lowStockProducts.length})',
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 14),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ...summary.lowStockProducts.map(
                (product) => _LowStockItem(
                  product: product,
                  canManage: canManage,
                  onAdjust: () => _showAdjustDialog(context, ref, product),
                ),
              ),
            ] else
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: AppColors.success.withValues(alpha: 0.2)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.check_circle_outline_rounded,
                        color: AppColors.success),
                    SizedBox(width: 12),
                    Text(
                      'Semua stok dalam kondisi baik!',
                      style: TextStyle(
                          color: AppColors.success,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showAdjustDialog(
      BuildContext context, WidgetRef ref, LowStockProductModel product) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => StockAdjustmentDialog(product: product),
    );
    if (result == true) {
      ref.read(stockSummaryProvider.notifier).refresh();
    }
  }
}

class _LowStockItem extends StatelessWidget {
  final LowStockProductModel product;
  final bool canManage;
  final VoidCallback onAdjust;

  const _LowStockItem({
    required this.product,
    required this.canManage,
    required this.onAdjust,
  });

  @override
  Widget build(BuildContext context) {
    final isOutOfStock = product.stock <= 0;
    final stockColor = isOutOfStock ? AppColors.error : AppColors.warning;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: stockColor.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          // Category icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: stockColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                product.category?.icon ?? '📦',
                style: const TextStyle(fontSize: 20),
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Product info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 13),
                ),
                Text(
                  product.sku,
                  style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textHint,
                      fontFamily: 'monospace'),
                ),
              ],
            ),
          ),

          // Stock info
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${product.stock} ${product.unit}',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: stockColor,
                ),
              ),
              Text(
                'Min: ${product.minStock}',
                style: const TextStyle(
                    fontSize: 11, color: AppColors.textSecondary),
              ),
            ],
          ),

          const SizedBox(width: 12),

          // Adjust button
          if (canManage)
            FilledButton.icon(
              onPressed: onAdjust,
              icon: const Icon(Icons.add, size: 14),
              label: const Text('Restock', style: TextStyle(fontSize: 12)),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.success,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
        ],
      ),
    );
  }
}

// ── Tab 2: Mutation History ────────────────────────────────────────────────

class _MutationHistoryTab extends ConsumerWidget {
  const _MutationHistoryTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final typeFilter = ref.watch(mutationTypeFilterProvider);
    final mutationsAsync = ref.watch(stockMutationsProvider);

    return Column(
      children: [
        // Filter bar
        Container(
          height: 48,
          color: Colors.white,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            children: [
              _FilterChip(
                label: 'Semua',
                selected: typeFilter == null,
                onTap: () =>
                    ref.read(mutationTypeFilterProvider.notifier).state = null,
              ),
              _FilterChip(
                label: 'Masuk (IN)',
                selected: typeFilter == 'IN',
                color: AppColors.success,
                onTap: () =>
                    ref.read(mutationTypeFilterProvider.notifier).state = 'IN',
              ),
              _FilterChip(
                label: 'Keluar (OUT)',
                selected: typeFilter == 'OUT',
                color: AppColors.error,
                onTap: () =>
                    ref.read(mutationTypeFilterProvider.notifier).state = 'OUT',
              ),
              _FilterChip(
                label: 'Koreksi',
                selected: typeFilter == 'ADJUSTMENT',
                color: AppColors.info,
                onTap: () => ref
                    .read(mutationTypeFilterProvider.notifier)
                    .state = 'ADJUSTMENT',
              ),
              _FilterChip(
                label: 'Void Return',
                selected: typeFilter == 'VOID_RETURN',
                color: AppColors.warning,
                onTap: () => ref
                    .read(mutationTypeFilterProvider.notifier)
                    .state = 'VOID_RETURN',
              ),
            ],
          ),
        ),
        const Divider(height: 1),

        // List
        Expanded(
          child: mutationsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline,
                      color: AppColors.error, size: 48),
                  const SizedBox(height: 12),
                  Text(err.toString(),
                      style: const TextStyle(color: AppColors.error)),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () =>
                        ref.read(stockMutationsProvider.notifier).refresh(),
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            ),
            data: (response) {
              if (response.data.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.history, size: 48, color: AppColors.textHint),
                      SizedBox(height: 12),
                      Text('Belum ada riwayat mutasi',
                          style: TextStyle(color: AppColors.textSecondary)),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: response.data.length,
                itemBuilder: (context, index) {
                  return MutationListTile(mutation: response.data[index]);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final Color? color;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.primary;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        selectedColor: c.withValues(alpha: 0.15),
        checkmarkColor: c,
        labelStyle: TextStyle(
          fontSize: 12,
          color: selected ? c : AppColors.textSecondary,
          fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }
}
