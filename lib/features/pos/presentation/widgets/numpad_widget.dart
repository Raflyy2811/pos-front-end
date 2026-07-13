import 'package:flutter/material.dart';
import 'package:pos_flutter/shared/theme/app_colors.dart';

class NumpadWidget extends StatefulWidget {
  final double initialValue;
  final String label;
  final Function(double) onConfirm;
  final VoidCallback onCancel;

  const NumpadWidget({
    super.key,
    required this.initialValue,
    required this.label,
    required this.onConfirm,
    required this.onCancel,
  });

  @override
  State<NumpadWidget> createState() => _NumpadWidgetState();
}

class _NumpadWidgetState extends State<NumpadWidget> {
  String _input = '';

  @override
  void initState() {
    super.initState();
    if (widget.initialValue > 0) {
      _input = widget.initialValue.toInt().toString();
    }
  }

  void _onKey(String key) {
    setState(() {
      if (key == '⌫') {
        if (_input.isNotEmpty) {
          _input = _input.substring(0, _input.length - 1);
        }
      } else if (key == '000') {
        _input += '000';
      } else {
        if (_input.length < 12) _input += key;
      }
    });
  }

  void _confirm() {
    final value = double.tryParse(_input) ?? 0;
    widget.onConfirm(value);
  }

  @override
  Widget build(BuildContext context) {
    final value = double.tryParse(_input) ?? 0;
    final display = value == 0 ? '0' : _input;

    return Container(
      width: 280,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(widget.label,
              style: const TextStyle(
                  fontSize: 13, color: AppColors.textSecondary)),
          const SizedBox(height: 8),

          // Display
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              display,
              style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary),
              textAlign: TextAlign.right,
            ),
          ),
          const SizedBox(height: 12),

          // Numpad grid
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1.6,
            children: [
              '7',
              '8',
              '9',
              '4',
              '5',
              '6',
              '1',
              '2',
              '3',
              '000',
              '0',
              '⌫',
            ]
                .map((key) => _NumKey(
                      label: key,
                      onTap: () => _onKey(key),
                      isDelete: key == '⌫',
                    ))
                .toList(),
          ),
          const SizedBox(height: 12),

          // Actions
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: widget.onCancel,
                  child: const Text('Batal'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: FilledButton(
                  onPressed: _confirm,
                  child: const Text('Konfirmasi'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NumKey extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isDelete;

  const _NumKey({
    required this.label,
    required this.onTap,
    this.isDelete = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: BoxDecoration(
          color: isDelete
              ? AppColors.error.withValues(alpha: 0.1)
              : AppColors.numpadButton,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isDelete
                ? AppColors.error.withValues(alpha: 0.3)
                : AppColors.border,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isDelete ? AppColors.error : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
