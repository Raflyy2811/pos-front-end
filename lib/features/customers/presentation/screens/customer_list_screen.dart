import 'package:flutter/material.dart';
import 'package:pos_flutter/shared/theme/app_colors.dart';

class CustomerListScreen extends StatelessWidget {
  const CustomerListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pelanggan')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.people_outline_rounded,
                size: 64, color: AppColors.primary),
            SizedBox(height: 16),
            Text('Customers Screen — Coming Soon',
                style: TextStyle(fontSize: 18, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}
