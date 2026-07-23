import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/report_provider.dart';
import '../../domain/entities/report_entity.dart';

class ReportFilterBar extends ConsumerWidget {
  const ReportFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final period = ref.watch(reportPeriodProvider);

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          SegmentedButton<ReportPeriod>(
            segments: const [
              ButtonSegment(value: ReportPeriod.daily, label: Text('Harian')),
              ButtonSegment(
                  value: ReportPeriod.monthly, label: Text('Bulanan')),
            ],
            selected: {period},
            onSelectionChanged: (val) =>
                ref.read(reportPeriodProvider.notifier).state = val.first,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: period == ReportPeriod.daily
                ? _DatePickerButton()
                : _MonthPickerButton(),
          ),
        ],
      ),
    );
  }
}

class _DatePickerButton extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = ref.watch(reportSelectedDateProvider);
    return OutlinedButton.icon(
      icon: const Icon(Icons.calendar_today, size: 16),
      label: Text(DateFormat('dd MMMM yyyy').format(date)),
      onPressed: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: date,
          firstDate: DateTime(2024),
          lastDate: DateTime.now(),
        );
        if (picked != null) {
          ref.read(reportSelectedDateProvider.notifier).state = picked;
        }
      },
    );
  }
}

class _MonthPickerButton extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = ref.watch(reportSelectedMonthProvider);
    final year = ref.watch(reportSelectedYearProvider);
    final label = DateFormat('MMMM yyyy').format(DateTime(year, month));

    return OutlinedButton.icon(
      icon: const Icon(Icons.calendar_month, size: 16),
      label: Text(label),
      onPressed: () async {
        final result = await showDialog<(int, int)>(
          context: context,
          builder: (_) => _MonthYearPickerDialog(month: month, year: year),
        );
        if (result != null) {
          ref.read(reportSelectedMonthProvider.notifier).state = result.$1;
          ref.read(reportSelectedYearProvider.notifier).state = result.$2;
        }
      },
    );
  }
}

class _MonthYearPickerDialog extends StatefulWidget {
  final int month;
  final int year;
  const _MonthYearPickerDialog({required this.month, required this.year});

  @override
  State<_MonthYearPickerDialog> createState() => _MonthYearPickerDialogState();
}

class _MonthYearPickerDialogState extends State<_MonthYearPickerDialog> {
  late int _month = widget.month;
  late int _year = widget.year;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Pilih Bulan'),
      content: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButton<int>(
            value: _month,
            items: List.generate(
              12,
              (i) => DropdownMenuItem(
                value: i + 1,
                child: Text(DateFormat('MMMM').format(DateTime(2024, i + 1))),
              ),
            ),
            onChanged: (val) => setState(() => _month = val!),
          ),
          const SizedBox(width: 12),
          DropdownButton<int>(
            value: _year,
            items: List.generate(
              5,
              (i) => DropdownMenuItem(
                value: DateTime.now().year - i,
                child: Text('${DateTime.now().year - i}'),
              ),
            ),
            onChanged: (val) => setState(() => _year = val!),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, (_month, _year)),
          child: const Text('Pilih'),
        ),
      ],
    );
  }
}
