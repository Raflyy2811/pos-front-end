import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/core/utils/currency_formatter.dart';
import 'package:pos_flutter/features/auth/presentation/providers/auth_provider.dart';
import 'package:pos_flutter/features/products/data/models/product_model.dart';
import 'package:pos_flutter/features/products/presentation/providers/product_provider.dart';
import 'package:pos_flutter/features/products/presentation/screens/product_form_screen.dart';
import 'package:pos_flutter/features/products/presentation/widgets/product_card.dart';
import 'package:pos_flutter/shared/theme/app_colors.dart';

class ProductListScreen extends ConsumerStatefulWidget {
  const ProductListScreen({super.key});

  @override
  ConsumerState<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends ConsumerState<ProductListScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final canManage = user?.canManageProducts ?? false;
    final productsAsync = ref.watch(productListProvider);
    final categoryFilter = ref.watch(productCategoryFilterProvider);
    final showInactive = ref.watch(productShowInactiveProvider);
    final categoriesAsync = ref.watch(categoriesProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // ── Top bar ──────────────────────────────────────────────
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(
              children: [
                const Text('Produk',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(width: 16),

                // Search
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Cari nama, SKU, barcode...',
                      prefixIcon: const Icon(Icons.search, size: 18),
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              const BorderSide(color: AppColors.border)),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              const BorderSide(color: AppColors.border)),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              const BorderSide(color: AppColors.primary)),
                    ),
                    onChanged: (val) {
                      ref.read(productQueryProvider.notifier).state = val;
                      ref.read(productCurrentPageProvider.notifier).state = 1;
                    },
                  ),
                ),
                const SizedBox(width: 10),

                // Show inactive toggle
                FilterChip(
                  label: const Text('Tampilkan nonaktif'),
                  selected: showInactive,
                  onSelected: (val) {
                    ref.read(productShowInactiveProvider.notifier).state = val;
                    ref.read(productCurrentPageProvider.notifier).state = 1;
                  },
                  selectedColor: AppColors.warning.withValues(alpha: 0.15),
                  checkmarkColor: AppColors.warning,
                  labelStyle: TextStyle(
                    fontSize: 12,
                    color: showInactive
                        ? AppColors.warning
                        : AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 10),

                // Tambah produk
                if (canManage)
                  FilledButton.icon(
                    onPressed: () => _openForm(context),
                    icon: const Icon(Icons.add, size: 16),
                    label: const Text('Tambah Produk'),
                    style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10)),
                  ),
              ],
            ),
          ),

          // ── Category filter ───────────────────────────────────────
          categoriesAsync.when(
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
            data: (categories) => Container(
              height: 44,
              color: Colors.white,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: const Text('Semua'),
                      selected: categoryFilter == null,
                      onSelected: (_) => ref
                          .read(productCategoryFilterProvider.notifier)
                          .state = null,
                      selectedColor: AppColors.primary.withValues(alpha: 0.15),
                      checkmarkColor: AppColors.primary,
                      labelStyle: TextStyle(
                        fontSize: 12,
                        color: categoryFilter == null
                            ? AppColors.primary
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                  ...categories.map((cat) {
                    final isSelected = categoryFilter == cat.id;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text('${cat.icon ?? ''} ${cat.name}'),
                        selected: isSelected,
                        onSelected: (_) {
                          ref
                              .read(productCategoryFilterProvider.notifier)
                              .state = isSelected ? null : cat.id;
                          ref.read(productCurrentPageProvider.notifier).state =
                              1;
                        },
                        selectedColor:
                            AppColors.primary.withValues(alpha: 0.15),
                        checkmarkColor: AppColors.primary,
                        labelStyle: TextStyle(
                          fontSize: 12,
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.textSecondary,
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),

          const Divider(height: 1),

          // ── Products grid ─────────────────────────────────────────
          Expanded(
            child: productsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => _ErrorView(
                message: err.toString(),
                onRetry: () => ref.read(productListProvider.notifier).refresh(),
              ),
              data: (response) {
                if (response.data.isEmpty) {
                  return const _EmptyView();
                }

                return Column(
                  children: [
                    // Stats bar
                    Container(
                      color: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      child: Row(
                        children: [
                          Text(
                            '${response.meta.total} produk ditemukan',
                            style: const TextStyle(
                                fontSize: 12, color: AppColors.textSecondary),
                          ),
                          const Spacer(),
                          // Low stock warning
                          ref.watch(lowStockProvider).when(
                                loading: () => const SizedBox.shrink(),
                                error: (_, __) => const SizedBox.shrink(),
                                data: (lowStock) => lowStock.isEmpty
                                    ? const SizedBox.shrink()
                                    : Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: AppColors.warning
                                              .withValues(alpha: 0.1),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border: Border.all(
                                              color: AppColors.warning
                                                  .withValues(alpha: 0.3)),
                                        ),
                                        child: Row(
                                          children: [
                                            const Icon(
                                                Icons.warning_amber_rounded,
                                                size: 14,
                                                color: AppColors.warning),
                                            const SizedBox(width: 4),
                                            Text(
                                              '${lowStock.length} produk stok rendah',
                                              style: const TextStyle(
                                                  fontSize: 11,
                                                  color: AppColors.warning,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ],
                                        ),
                                      ),
                              ),
                        ],
                      ),
                    ),

                    // Grid
                    Expanded(
                      child: GridView.builder(
                        padding: const EdgeInsets.all(12),
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 220,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 0.72,
                        ),
                        itemCount: response.data.length,
                        itemBuilder: (context, index) {
                          final product = response.data[index];
                          return ProductCard(
                            product: product,
                            onTap: () => _showDetail(context, product),
                            onEdit: canManage
                                ? () => _openForm(context, product: product)
                                : null,
                            onToggleActive: canManage
                                ? () => _toggleActive(context, product)
                                : null,
                          );
                        },
                      ),
                    ),

                    // Pagination
                    if (response.meta.totalPages > 1)
                      _Pagination(meta: response.meta),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _openForm(BuildContext context, {ProductModel? product}) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ProductFormScreen(product: product),
      ),
    );
    if (result == true) {
      ref.read(productListProvider.notifier).refresh();
    }
  }

  void _showDetail(BuildContext context, ProductModel product) {
    showDialog(
      context: context,
      builder: (ctx) => _ProductDetailDialog(product: product),
    );
  }

  Future<void> _toggleActive(BuildContext context, ProductModel product) async {
    final action = product.isActive ? 'nonaktifkan' : 'aktifkan';
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('${action[0].toUpperCase()}${action.substring(1)} Produk'),
        content: Text('Yakin ingin $action "${product.name}"?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Batal')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(
                backgroundColor:
                    product.isActive ? AppColors.warning : AppColors.success),
            child: Text(product.isActive ? 'Nonaktifkan' : 'Aktifkan'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await ref
            .read(productListProvider.notifier)
            .toggleActive(product.id, product.isActive);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  'Produk berhasil di${product.isActive ? 'nonaktifkan' : 'aktifkan'}'),
              backgroundColor: AppColors.success,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(e.toString()),
              backgroundColor: AppColors.error,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    }
  }
}

// ── Product Detail Dialog ──────────────────────────────────────────────────

class _ProductDetailDialog extends StatelessWidget {
  final ProductModel product;

  const _ProductDetailDialog({required this.product});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SizedBox(
        width: 360,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      product.name,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              const Divider(),
              _DetailRow('SKU', product.sku),
              if (product.barcode != null)
                _DetailRow('Barcode', product.barcode!),
              _DetailRow('Kategori',
                  '${product.category?.icon ?? ''} ${product.category?.name ?? '-'}'),
              _DetailRow('Harga Jual', CurrencyFormatter.format(product.price)),
              _DetailRow(
                  'Harga Modal', CurrencyFormatter.format(product.costPrice)),
              _DetailRow('Stok', '${product.stock} ${product.unit}'),
              _DetailRow('Stok Min', '${product.minStock} ${product.unit}'),
              _DetailRow('Status', product.isActive ? '✅ Aktif' : '❌ Nonaktif'),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Tutup'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(label,
                style: const TextStyle(
                    color: AppColors.textSecondary, fontSize: 13)),
          ),
          Expanded(
            child: Text(value,
                style:
                    const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

// ── Pagination ─────────────────────────────────────────────────────────────

class _Pagination extends ConsumerWidget {
  final ProductMeta meta;

  const _Pagination({required this.meta});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPage = ref.watch(productCurrentPageProvider);

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: currentPage <= 1
                ? null
                : () {
                    ref.read(productCurrentPageProvider.notifier).state =
                        currentPage - 1;
                  },
          ),
          Text(
            'Halaman $currentPage dari ${meta.totalPages}',
            style: const TextStyle(fontSize: 13),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: currentPage >= meta.totalPages
                ? null
                : () {
                    ref.read(productCurrentPageProvider.notifier).state =
                        currentPage + 1;
                  },
          ),
        ],
      ),
    );
  }
}

// ── Helper views ───────────────────────────────────────────────────────────

class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inventory_2_outlined, size: 64, color: AppColors.textHint),
          SizedBox(height: 12),
          Text('Tidak ada produk ditemukan',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: AppColors.error),
          const SizedBox(height: 12),
          Text(message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.error)),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Coba Lagi'),
          ),
        ],
      ),
    );
  }
}
