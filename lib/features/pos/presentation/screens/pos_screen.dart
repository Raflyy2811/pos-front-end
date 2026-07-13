import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/features/pos/presentation/providers/cart_provider.dart';
import 'package:pos_flutter/features/pos/presentation/providers/pos_provider.dart';
import 'package:pos_flutter/features/pos/presentation/widgets/cart_panel.dart';
import 'package:pos_flutter/features/pos/presentation/widgets/product_grid.dart';
import 'package:pos_flutter/shared/theme/app_colors.dart';

class PosScreen extends ConsumerStatefulWidget {
  const PosScreen({super.key});

  @override
  ConsumerState<PosScreen> createState() => _PosScreenState();
}

class _PosScreenState extends ConsumerState<PosScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // ── Top Bar ──────────────────────────────────────────────
          _TopBar(searchController: _searchController),

          // ── Content ──────────────────────────────────────────────
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Kiri: Product Grid
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      // Category filter
                      const _CategoryFilter(),
                      // Products
                      const Expanded(child: ProductGrid()),
                    ],
                  ),
                ),

                // Kanan: Cart Panel
                const VerticalDivider(width: 1),
                SizedBox(
                  width: 340,
                  child: const CartPanel(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Top Bar ────────────────────────────────────────────────────────────────

class _TopBar extends ConsumerWidget {
  final TextEditingController searchController;

  const _TopBar({required this.searchController});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: Colors.white,
      child: Row(
        children: [
          const Text(
            'Kasir',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(width: 16),

          // Search
          Expanded(
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Cari produk atau scan barcode...',
                prefixIcon: const Icon(Icons.search, size: 18),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                isDense: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.primary),
                ),
              ),
              onChanged: (val) {
                ref.read(productSearchQueryProvider.notifier).state = val;
              },
            ),
          ),

          const SizedBox(width: 12),

          // Refresh
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh produk',
            onPressed: () {
              searchController.clear();
              ref.read(productSearchQueryProvider.notifier).state = '';
              ref.invalidate(posProductsProvider);
            },
          ),
        ],
      ),
    );
  }
}

// ── Category Filter ────────────────────────────────────────────────────────

class _CategoryFilter extends ConsumerWidget {
  const _CategoryFilter();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCategory = ref.watch(selectedCategoryProvider);

    // Kategori dari produk yang sudah ada
    final productsAsync = ref.watch(posProductsProvider);
    final categories = productsAsync.valueOrNull
            ?.map((p) => p.category)
            .whereType<dynamic>()
            .toSet()
            .toList() ??
        [];

    if (categories.isEmpty) return const SizedBox.shrink();

    return Container(
      height: 44,
      color: Colors.white,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        children: [
          // All
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: const Text('Semua'),
              selected: selectedCategory == null,
              onSelected: (_) =>
                  ref.read(selectedCategoryProvider.notifier).state = null,
              selectedColor: AppColors.primary.withValues(alpha: 0.15),
              checkmarkColor: AppColors.primary,
              labelStyle: TextStyle(
                fontSize: 12,
                color: selectedCategory == null
                    ? AppColors.primary
                    : AppColors.textSecondary,
                fontWeight: selectedCategory == null
                    ? FontWeight.w600
                    : FontWeight.normal,
              ),
            ),
          ),

          // Per category
          ...categories.map((cat) {
            final isSelected = selectedCategory == cat.id;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text('${cat.icon ?? ''} ${cat.name}'),
                selected: isSelected,
                onSelected: (_) => ref
                    .read(selectedCategoryProvider.notifier)
                    .state = isSelected ? null : cat.id,
                selectedColor: AppColors.primary.withValues(alpha: 0.15),
                checkmarkColor: AppColors.primary,
                labelStyle: TextStyle(
                  fontSize: 12,
                  color:
                      isSelected ? AppColors.primary : AppColors.textSecondary,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
