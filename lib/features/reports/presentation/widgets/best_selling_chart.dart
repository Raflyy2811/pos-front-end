import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/report_entity.dart';
import '../../../../shared/theme/app_colors.dart';

class BestSellingChart extends StatelessWidget {
  final List<BestSellingProductEntity> products;

  const BestSellingChart({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const SizedBox(
        height: 220,
        child: Center(child: Text('Belum ada data penjualan produk')),
      );
    }

    final top = products.take(5).toList();
    final maxQty =
        top.map((p) => p.quantitySold).reduce((a, b) => a > b ? a : b);

    return SizedBox(
      height: 260,
      child: Padding(
        padding: const EdgeInsets.only(top: 16, right: 16),
        child: BarChart(
          BarChartData(
            maxY: (maxQty * 1.3).toDouble(),
            gridData: const FlGridData(show: false),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              topTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              leftTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 64,
                  getTitlesWidget: (value, meta) {
                    final i = value.toInt();
                    if (i < 0 || i >= top.length) return const SizedBox();
                    final name = top[i].productName;
                    return Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        name.length > 8 ? '${name.substring(0, 8)}…' : name,
                        style: const TextStyle(fontSize: 9),
                        textAlign: TextAlign.center,
                      ),
                    );
                  },
                ),
              ),
            ),
            barTouchData: BarTouchData(
              touchTooltipData: BarTouchTooltipData(
                getTooltipItem: (group, _, rod, __) {
                  final p = top[group.x.toInt()];
                  return BarTooltipItem(
                    '${p.productName}\n${p.quantitySold} terjual',
                    const TextStyle(color: Colors.white, fontSize: 11),
                  );
                },
              ),
            ),
            barGroups: [
              for (int i = 0; i < top.length; i++)
                BarChartGroupData(
                  x: i,
                  barRods: [
                    BarChartRodData(
                      toY: top[i].quantitySold.toDouble(),
                      color: AppColors.primary,
                      width: 22,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(6),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
