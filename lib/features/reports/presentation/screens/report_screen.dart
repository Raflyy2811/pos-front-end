import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/report_provider.dart';
import '../widgets/report_filter_bar.dart';
import '../widgets/best_selling_chart.dart';
import '../widgets/cashier_performance_tile.dart';
import '../../domain/entities/report_entity.dart';
import '../../../../core/utils/currency_formatter.dart';

class ReportScreen extends ConsumerWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final period = ref.watch(reportPeriodProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Laporan')),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(dailyReportProvider);
          ref.invalidate(monthlyReportProvider);
          ref.invalidate(bestSellingProvider);
          ref.invalidate(cashierPerformanceProvider);
        },
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            const ReportFilterBar(),
            if (period == ReportPeriod.daily)
              const _DailyReportSection()
            else
              const _MonthlyReportSection(),
            const Divider(height: 32),
            const _SectionHeader('Produk Terlaris (30 hari terakhir)'),
            const _BestSellingSection(),
            const Divider(height: 32),
            const _SectionHeader('Performa Kasir (30 hari terakhir)'),
            const _CashierPerformanceSection(),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Text(title, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// DAILY REPORT
// ═══════════════════════════════════════════════════════════
class _DailyReportSection extends ConsumerWidget {
  const _DailyReportSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(dailyReportProvider);

    return async.when(
      data: (report) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: _StatBox(
                    label: 'Total Penjualan',
                    value: CurrencyFormatter.format(report.totalRevenue),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatBox(
                    label: 'Transaksi',
                    value: '${report.totalTransactions}',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatBox(
                    label: 'Rata-rata Transaksi',
                    value: CurrencyFormatter.format(report.averageTransaction),
                  ),
                ),
              ],
            ),
            if (report.totalDiscount > 0 || report.totalTax > 0) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _StatBox(
                      label: 'Total Diskon',
                      value: CurrencyFormatter.format(report.totalDiscount),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatBox(
                      label: 'Total Pajak',
                      value: CurrencyFormatter.format(report.totalTax),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 16),
            Text('Rincian Metode Pembayaran',
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            if (report.paymentBreakdown.isEmpty)
              const Text('Tidak ada transaksi pada tanggal ini')
            else
              ...report.paymentBreakdown.map(
                (p) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${p.method} (${p.count}x)'),
                      Text(CurrencyFormatter.format(p.total),
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
      loading: () => const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Padding(
        padding: const EdgeInsets.all(16),
        child: Text('Gagal memuat laporan harian: $e'),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// MONTHLY REPORT
// ═══════════════════════════════════════════════════════════
class _MonthlyReportSection extends ConsumerWidget {
  const _MonthlyReportSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(monthlyReportProvider);

    return async.when(
      data: (report) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: _StatBox(
                    label: 'Total Penjualan',
                    value: CurrencyFormatter.format(report.totalRevenue),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatBox(
                    label: 'Total Transaksi',
                    value: '${report.totalTransactions}',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatBox(
                    label: 'Rata-rata Transaksi',
                    value: CurrencyFormatter.format(report.averageTransaction),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text('Rincian Metode Pembayaran',
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            if (report.paymentBreakdown.isEmpty)
              const Text('Tidak ada transaksi bulan ini')
            else
              ...report.paymentBreakdown.map(
                (p) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${p.method} (${p.count}x)'),
                      Text(CurrencyFormatter.format(p.total),
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ),
            if (report.topProducts.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text('Produk Terlaris Bulan Ini',
                  style: Theme.of(context).textTheme.titleSmall),
              BestSellingChart(products: report.topProducts),
            ],
          ],
        ),
      ),
      loading: () => const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Padding(
        padding: const EdgeInsets.all(16),
        child: Text('Gagal memuat laporan bulanan: $e'),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// BEST SELLING (30 hari terakhir)
// ═══════════════════════════════════════════════════════════
class _BestSellingSection extends ConsumerWidget {
  const _BestSellingSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(bestSellingProvider);
    return async.when(
      data: (list) => BestSellingChart(products: list),
      loading: () => const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Padding(
        padding: const EdgeInsets.all(16),
        child: Text('Gagal memuat produk terlaris: $e'),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// CASHIER PERFORMANCE (30 hari terakhir)
// ═══════════════════════════════════════════════════════════
class _CashierPerformanceSection extends ConsumerWidget {
  const _CashierPerformanceSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(cashierPerformanceProvider);
    return async.when(
      data: (list) {
        if (list.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Belum ada data performa kasir'),
          );
        }
        final sorted = [...list]
          ..sort((a, b) => b.totalSales.compareTo(a.totalSales));
        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: sorted.length,
          itemBuilder: (context, i) => CashierPerformanceTile(
            cashier: sorted[i],
            rank: i + 1,
          ),
        );
      },
      loading: () => const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Padding(
        padding: const EdgeInsets.all(16),
        child: Text('Gagal memuat performa kasir: $e'),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  const _StatBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).dividerColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
