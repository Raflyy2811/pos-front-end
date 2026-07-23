import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pos_flutter/features/auth/presentation/providers/auth_provider.dart';
import 'package:pos_flutter/features/customers/data/models/customer_model.dart';
import 'package:pos_flutter/features/customers/presentation/providers/customer_provider.dart';
import 'package:pos_flutter/features/customers/presentation/widgets/customer_card.dart';
import 'package:pos_flutter/features/customers/presentation/widgets/customer_detail_sheet.dart';
import 'package:pos_flutter/features/customers/presentation/widgets/customer_form_dialog.dart';
import 'package:pos_flutter/shared/theme/app_colors.dart';

class CustomerListScreen extends ConsumerStatefulWidget {
  const CustomerListScreen({super.key});

  @override
  ConsumerState<CustomerListScreen> createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends ConsumerState<CustomerListScreen> {
  final _searchController = TextEditingController();
  CustomerModel? _selectedCustomer;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final canManage = user?.canManageProducts ?? false;
    final customersAsync = ref.watch(customerListProvider);
    final currentPage = ref.watch(customerPageProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Row(
        children: [
          // ── Left: List ────────────────────────────────────────────
          Expanded(
            child: Column(
              children: [
                // Top bar
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  child: Row(
                    children: [
                      const Text('Pelanggan',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w700)),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: 'Cari nama, HP, email...',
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
                            ref.read(customerQueryProvider.notifier).state =
                                val;
                            ref.read(customerPageProvider.notifier).state = 1;
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      FilledButton.icon(
                        onPressed: () => _openForm(context),
                        icon: const Icon(Icons.person_add_outlined, size: 16),
                        label: const Text('Tambah'),
                        style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10)),
                      ),
                    ],
                  ),
                ),

                const Divider(height: 1),

                // List
                Expanded(
                  child: customersAsync.when(
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (err, _) => Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error_outline,
                              color: AppColors.error, size: 48),
                          const SizedBox(height: 12),
                          Text(err.toString(),
                              style: const TextStyle(color: AppColors.error)),
                          const SizedBox(height: 12),
                          FilledButton(
                            onPressed: () => ref
                                .read(customerListProvider.notifier)
                                .refresh(),
                            child: const Text('Coba Lagi'),
                          ),
                        ],
                      ),
                    ),
                    data: (response) {
                      if (response.data.isEmpty) {
                        return const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.people_outline_rounded,
                                  size: 64, color: AppColors.textHint),
                              SizedBox(height: 12),
                              Text('Belum ada pelanggan',
                                  style: TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 14)),
                            ],
                          ),
                        );
                      }

                      return Column(
                        children: [
                          // Stats
                          Container(
                            color: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            child: Row(
                              children: [
                                Text(
                                  '${response.meta.total} pelanggan',
                                  style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary),
                                ),
                              ],
                            ),
                          ),

                          Expanded(
                            child: ListView.builder(
                              padding: const EdgeInsets.all(12),
                              itemCount: response.data.length,
                              itemBuilder: (ctx, i) {
                                final customer = response.data[i];
                                final isSelected =
                                    _selectedCustomer?.id == customer.id;
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Container(
                                    decoration: isSelected
                                        ? BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            border: Border.all(
                                                color: AppColors.primary,
                                                width: 2),
                                          )
                                        : null,
                                    child: CustomerCard(
                                      customer: customer,
                                      onTap: () => setState(
                                          () => _selectedCustomer = customer),
                                      onEdit: canManage
                                          ? () => _openForm(context,
                                              customer: customer)
                                          : null,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),

                          // Pagination
                          if (response.meta.totalPages > 1)
                            Container(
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
                                            ref
                                                .read(customerPageProvider
                                                    .notifier)
                                                .state = currentPage - 1;
                                          },
                                  ),
                                  Text(
                                    'Halaman $currentPage dari ${response.meta.totalPages}',
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.chevron_right),
                                    onPressed:
                                        currentPage >= response.meta.totalPages
                                            ? null
                                            : () {
                                                ref
                                                    .read(customerPageProvider
                                                        .notifier)
                                                    .state = currentPage + 1;
                                              },
                                  ),
                                ],
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // ── Right: Detail panel ───────────────────────────────────
          if (_selectedCustomer != null)
            CustomerDetailSheet(
              customer: _selectedCustomer!,
              canManage: canManage,
            ),
        ],
      ),
    );
  }

  void _openForm(BuildContext context, {CustomerModel? customer}) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => CustomerFormDialog(customer: customer),
    );
    if (result == true && mounted) {
      ref.read(customerListProvider.notifier).refresh();
    }
  }
}
