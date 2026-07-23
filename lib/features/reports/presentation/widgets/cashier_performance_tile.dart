import 'package:flutter/material.dart';
import '../../domain/entities/report_entity.dart';
import '../../../../core/utils/currency_formatter.dart';

class CashierPerformanceTile extends StatelessWidget {
  final CashierPerformanceEntity cashier;
  final int rank;

  const CashierPerformanceTile({
    super.key,
    required this.cashier,
    required this.rank,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        child: Text('$rank'),
      ),
      title: Text(cashier.cashierName,
          style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(
        '${cashier.transactionCount} transaksi • rata-rata '
        '${CurrencyFormatter.format(cashier.averageTransaction)}',
      ),
      trailing: Text(
        CurrencyFormatter.format(cashier.totalSales),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
