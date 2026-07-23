import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/features/products/data/models/product_model.dart';
import 'package:pos_flutter/features/products/presentation/providers/product_provider.dart';
import 'package:pos_flutter/shared/theme/app_colors.dart';

class ProductFormScreen extends ConsumerStatefulWidget {
  final ProductModel? product; // null = create, not null = edit

  const ProductFormScreen({super.key, this.product});

  @override
  ConsumerState<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends ConsumerState<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  late final TextEditingController _skuController;
  late final TextEditingController _nameController;
  late final TextEditingController _descController;
  late final TextEditingController _barcodeController;
  late final TextEditingController _priceController;
  late final TextEditingController _costPriceController;
  late final TextEditingController _stockController;
  late final TextEditingController _minStockController;
  late final TextEditingController _unitController;
  String? _selectedCategoryId;
  bool _isActive = true;

  bool get _isEdit => widget.product != null;

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _skuController = TextEditingController(text: p?.sku ?? '');
    _nameController = TextEditingController(text: p?.name ?? '');
    _descController = TextEditingController(text: p?.description ?? '');
    _barcodeController = TextEditingController(text: p?.barcode ?? '');
    _priceController =
        TextEditingController(text: p?.price.toStringAsFixed(0) ?? '');
    _costPriceController =
        TextEditingController(text: p?.costPrice.toStringAsFixed(0) ?? '0');
    _stockController = TextEditingController(text: p?.stock.toString() ?? '0');
    _minStockController =
        TextEditingController(text: p?.minStock.toString() ?? '5');
    _unitController = TextEditingController(text: p?.unit ?? 'pcs');
    _selectedCategoryId = p?.categoryId;
    _isActive = p?.isActive ?? true;
  }

  @override
  void dispose() {
    _skuController.dispose();
    _nameController.dispose();
    _descController.dispose();
    _barcodeController.dispose();
    _priceController.dispose();
    _costPriceController.dispose();
    _stockController.dispose();
    _minStockController.dispose();
    _unitController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCategoryId == null) {
      _showError('Pilih kategori terlebih dahulu');
      return;
    }

    setState(() => _isLoading = true);

    final data = {
      'sku': _skuController.text.trim(),
      'name': _nameController.text.trim(),
      'description': _descController.text.trim().isEmpty
          ? null
          : _descController.text.trim(),
      'barcode': _barcodeController.text.trim().isEmpty
          ? null
          : _barcodeController.text.trim(),
      'price': double.tryParse(_priceController.text) ?? 0,
      'costPrice': double.tryParse(_costPriceController.text) ?? 0,
      'stock': int.tryParse(_stockController.text) ?? 0,
      'minStock': int.tryParse(_minStockController.text) ?? 5,
      'unit': _unitController.text.trim(),
      'categoryId': _selectedCategoryId,
      if (_isEdit) 'isActive': _isActive,
    };

    try {
      if (_isEdit) {
        await ref
            .read(productListProvider.notifier)
            .updateProduct(widget.product!.id, data);
      } else {
        await ref.read(productListProvider.notifier).createProduct(data);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isEdit
                ? 'Produk berhasil diupdate'
                : 'Produk berhasil dibuat'),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
          ),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) _showError(e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categoriesAsync = ref.watch(categoriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? 'Edit Produk' : 'Tambah Produk'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton(
              onPressed: _isLoading ? null : _save,
              child: _isLoading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 2))
                  : Text(_isEdit ? 'Simpan' : 'Buat Produk'),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Section: Info Dasar ──────────────────────────
                  _SectionTitle(title: 'Informasi Dasar'),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _Field(
                          label: 'SKU *',
                          controller: _skuController,
                          hint: 'Contoh: MNM-001',
                          enabled: !_isEdit,
                          validator: (v) =>
                              v!.isEmpty ? 'SKU wajib diisi' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _Field(
                          label: 'Barcode',
                          controller: _barcodeController,
                          hint: 'Scan atau ketik barcode',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _Field(
                    label: 'Nama Produk *',
                    controller: _nameController,
                    hint: 'Nama produk yang jelas',
                    validator: (v) =>
                        v!.isEmpty ? 'Nama produk wajib diisi' : null,
                  ),
                  const SizedBox(height: 14),
                  _Field(
                    label: 'Deskripsi',
                    controller: _descController,
                    hint: 'Deskripsi produk (opsional)',
                    maxLines: 2,
                  ),
                  const SizedBox(height: 14),

                  // Kategori dropdown
                  _SectionLabel(label: 'Kategori *'),
                  const SizedBox(height: 6),
                  categoriesAsync.when(
                    loading: () => const LinearProgressIndicator(),
                    error: (e, _) => Text('Error load kategori: $e',
                        style: const TextStyle(color: AppColors.error)),
                    data: (categories) => DropdownButtonFormField<String>(
                      value: _selectedCategoryId,
                      decoration: _inputDecoration('Pilih kategori'),
                      items: categories
                          .map((c) => DropdownMenuItem(
                                value: c.id,
                                child: Text('${c.icon ?? ''} ${c.name}'),
                              ))
                          .toList(),
                      onChanged: (val) =>
                          setState(() => _selectedCategoryId = val),
                      validator: (v) =>
                          v == null ? 'Kategori wajib dipilih' : null,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ── Section: Harga ───────────────────────────────
                  _SectionTitle(title: 'Harga'),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _Field(
                          label: 'Harga Jual *',
                          controller: _priceController,
                          hint: '0',
                          keyboardType: TextInputType.number,
                          prefix: 'Rp',
                          validator: (v) {
                            if (v!.isEmpty) return 'Harga jual wajib diisi';
                            if ((double.tryParse(v) ?? 0) <= 0) {
                              return 'Harga harus lebih dari 0';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _Field(
                          label: 'Harga Modal',
                          controller: _costPriceController,
                          hint: '0',
                          keyboardType: TextInputType.number,
                          prefix: 'Rp',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // ── Section: Stok ────────────────────────────────
                  _SectionTitle(title: 'Stok & Satuan'),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _Field(
                          label: _isEdit ? 'Stok Saat Ini' : 'Stok Awal',
                          controller: _stockController,
                          hint: '0',
                          keyboardType: TextInputType.number,
                          enabled: !_isEdit,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _Field(
                          label: 'Stok Minimum',
                          controller: _minStockController,
                          hint: '5',
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _Field(
                          label: 'Satuan',
                          controller: _unitController,
                          hint: 'pcs / kg / liter',
                        ),
                      ),
                    ],
                  ),

                  // Status (edit only)
                  if (_isEdit) ...[
                    const SizedBox(height: 24),
                    _SectionTitle(title: 'Status'),
                    const SizedBox(height: 8),
                    SwitchListTile(
                      title: const Text('Produk Aktif'),
                      subtitle: Text(_isActive
                          ? 'Produk bisa dijual di kasir'
                          : 'Produk tidak muncul di kasir'),
                      value: _isActive,
                      onChanged: (val) => setState(() => _isActive = val),
                      activeColor: AppColors.success,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: AppColors.border),
                      ),
                      tileColor: Colors.white,
                    ),
                  ],

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    );
  }
}

// ── Helper Widgets ─────────────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        const Divider(height: 1),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;

  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimary,
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? hint;
  final int maxLines;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final bool enabled;
  final String? prefix;

  const _Field({
    required this.label,
    required this.controller,
    this.hint,
    this.maxLines = 1,
    this.keyboardType,
    this.validator,
    this.enabled = true,
    this.prefix,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          enabled: enabled,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            prefixText: prefix != null ? '$prefix ' : null,
            filled: true,
            fillColor: enabled ? Colors.white : AppColors.background,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
        ),
      ],
    );
  }
}
