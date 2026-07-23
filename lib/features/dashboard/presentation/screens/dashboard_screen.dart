import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/dashboard_provider.dart';
import '../widgets/dashboard_summary_card.dart';
import '../widgets/recent_transactions_list.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../shared/theme/app_colors.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(dashboardSummaryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: RefreshIndicator(
        onRefresh: () => ref.read(dashboardSummaryProvider.notifier).refresh(),
        child: async.when(
          data: (summary) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.2,
                children: [
                  DashboardSummaryCard(
                    label: 'Penjualan Hari Ini',
                    value: CurrencyFormatter.format(summary.todaySales),
                    icon: Icons.today,
                    color: AppColors.primary,
                  ),
                  DashboardSummaryCard(
                    label: 'Transaksi Hari Ini',
                    value: '${summary.todayTransactions}',
                    icon: Icons.receipt_long,
                    color: AppColors.info,
                  ),
                  DashboardSummaryCard(
                    label: 'Penjualan Bulan Ini',
                    value: CurrencyFormatter.format(summary.monthSales),
                    icon: Icons.calendar_month,
                    color: AppColors.success,
                  ),
                  DashboardSummaryCard(
                    label: 'Transaksi Bulan Ini',
                    value: '${summary.monthTransactions}',
                    icon: Icons.bar_chart,
                    color: AppColors.warning,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              if (summary.lowStockProducts.isNotEmpty) ...[
                Card(
                  color: AppColors.warning.withOpacity(0.08),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: AppColors.warning.withOpacity(0.3)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.warning_amber_rounded,
                                color: AppColors.warning),
                            const SizedBox(width: 8),
                            Text(
                                'Stok Menipis (${summary.lowStockProducts.length})',
                                style: Theme.of(context).textTheme.titleSmall),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ...summary.lowStockProducts.take(5).map(
                              (p) => Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 4),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(child: Text(p.name)),
                                    Text('${p.stock}/${p.minStock}',
                                        style: TextStyle(
                                            color: AppColors.warning,
                                            fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
              Text('Transaksi Terbaru',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Card(
                child: RecentTransactionsList(
                  transactions: summary.recentTransactions,
                ),
              ),
            ],
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Gagal memuat dashboard: $e')),
        ),
      ),
    );
  }
}
