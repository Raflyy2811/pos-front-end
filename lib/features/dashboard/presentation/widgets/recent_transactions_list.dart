import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/dashboard_entity.dart';
import '../../../../core/utils/currency_formatter.dart';

class RecentTransactionsList extends StatelessWidget {
  final List<RecentTransactionEntity> transactions;

  const RecentTransactionsList({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    if (transactions.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: Text('Belum ada transaksi hari ini')),
      );
    }

    final timeFmt = DateFormat('HH:mm');

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: transactions.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final tx = transactions[index];
        return ListTile(
          dense: true,
          leading: const CircleAvatar(
            radius: 16,
            child: Icon(Icons.receipt_long, size: 16),
          ),
          title: Text(tx.invoiceNumber,
              style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text('${tx.cashierName} • ${timeFmt.format(tx.createdAt)}'),
          trailing: Text(
            CurrencyFormatter.format(tx.total),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        );
      },
    );
  }
}
