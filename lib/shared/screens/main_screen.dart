import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pos_flutter/core/router/app_routes.dart';
import 'package:pos_flutter/features/auth/presentation/providers/auth_provider.dart';
import 'package:pos_flutter/shared/theme/app_colors.dart';
import 'package:pos_flutter/features/pos/presentation/screens/pos_screen.dart';
import 'package:pos_flutter/features/products/presentation/screens/product_list_screen.dart';
import 'package:pos_flutter/features/inventory/presentation/screens/inventory_screen.dart';
import 'package:pos_flutter/features/customers/presentation/screens/customer_list_screen.dart';
import 'package:pos_flutter/features/reports/presentation/screens/report_screen.dart';
import 'package:pos_flutter/features/settings/presentation/screens/settings_screen.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  int _selectedIndex = 0;

  List<_NavItem> _getNavItems(bool canManage) => [
        _NavItem(
          icon: Icons.point_of_sale_rounded,
          label: 'Kasir',
          screen: const PosScreen(),
          showAlways: true,
        ),
        _NavItem(
          icon: Icons.inventory_2_outlined,
          label: 'Produk',
          screen: const ProductListScreen(),
          showAlways: true,
        ),
        _NavItem(
          icon: Icons.warehouse_outlined,
          label: 'Inventori',
          screen: const InventoryScreen(),
          showAlways: true,
        ),
        _NavItem(
          icon: Icons.people_outline_rounded,
          label: 'Pelanggan',
          screen: const CustomerListScreen(),
          showAlways: true,
        ),
        _NavItem(
          icon: Icons.bar_chart_rounded,
          label: 'Laporan',
          screen: const ReportScreen(),
          showAlways: false,
          ownerOnly: true,
        ),
        _NavItem(
          icon: Icons.settings_outlined,
          label: 'Pengaturan',
          screen: const SettingsScreen(),
          showAlways: true,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final canManage = user?.canManageProducts ?? false;
    final navItems = _getNavItems(canManage)
        .where((item) => item.showAlways || (item.ownerOnly && canManage))
        .toList();

    final currentScreen = navItems[_selectedIndex].screen;

    return Scaffold(
      body: Row(
        children: [
          // ── Sidebar ───────────────────────────────────────────────
          _Sidebar(
            selectedIndex: _selectedIndex,
            navItems: navItems,
            user: user,
            onItemSelected: (index) => setState(() => _selectedIndex = index),
            onLogout: _logout,
          ),

          // ── Divider ───────────────────────────────────────────────
          const VerticalDivider(width: 1),

          // ── Main Content ──────────────────────────────────────────
          Expanded(child: currentScreen),
        ],
      ),
    );
  }

  Future<void> _logout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Logout'),
        content: const Text('Yakin ingin keluar dari aplikasi?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      await ref.read(authNotifierProvider.notifier).logout();
      if (mounted) context.go(AppRoutes.login);
    }
  }
}

// ── Sidebar Widget ─────────────────────────────────────────────────────────

class _Sidebar extends StatelessWidget {
  final int selectedIndex;
  final List<_NavItem> navItems;
  final dynamic user;
  final ValueChanged<int> onItemSelected;
  final VoidCallback onLogout;

  const _Sidebar({
    required this.selectedIndex,
    required this.navItems,
    required this.user,
    required this.onItemSelected,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: Colors.white,
      child: Column(
        children: [
          // Header / Logo
          Container(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.point_of_sale_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'POS System',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      user?.branchName ?? 'Toko Utama',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Divider(height: 1),
          const SizedBox(height: 8),

          // Nav items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: navItems.length,
              itemBuilder: (context, index) {
                final item = navItems[index];
                final isSelected = index == selectedIndex;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: ListTile(
                    selected: isSelected,
                    selectedTileColor: AppColors.primary.withValues(alpha: 0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    leading: Icon(
                      item.icon,
                      size: 20,
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textSecondary,
                    ),
                    title: Text(
                      item.label,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textPrimary,
                      ),
                    ),
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                    onTap: () => onItemSelected(index),
                  ),
                );
              },
            ),
          ),

          const Divider(height: 1),

          // User info + logout
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColors.primary,
                  child: Text(
                    user?.name.substring(0, 1).toUpperCase() ?? 'U',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user?.name ?? '',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        user?.role ?? '',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.logout_rounded, size: 18),
                  color: AppColors.textSecondary,
                  tooltip: 'Logout',
                  onPressed: onLogout,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Nav Item Model ─────────────────────────────────────────────────────────

class _NavItem {
  final IconData icon;
  final String label;
  final Widget screen;
  final bool showAlways;
  final bool ownerOnly;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.screen,
    this.showAlways = true,
    this.ownerOnly = false,
  });
}
