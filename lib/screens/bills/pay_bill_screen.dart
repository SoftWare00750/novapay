import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../widgets/common.dart';
import '../../widgets/image_placeholder.dart';
import '../transactions/payment_history_screen.dart';
import 'bill_payment_screen.dart';

class PayBillScreen extends StatelessWidget {
  const PayBillScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const ScreenHeader(title: 'Pay the bill'),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          ...MockData.bills.map((bill) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _BillTile(
                  bill: bill,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => BillPaymentScreen(bill: bill)),
                  ),
                ),
              )),
          const SizedBox(height: 6),
          GestureDetector(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const PaymentHistoryScreen()),
            ),
            child: const Text(
              'Check Payment history',
              style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

class _BillTile extends StatelessWidget {
  final BillType bill;
  final VoidCallback onTap;
  const _BillTile({required this.bill, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceWhite,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 16,
                  offset: const Offset(0, 6)),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(bill.title,
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(bill.subtitle,
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5)),
                  ],
                ),
              ),
              // Distinct multi-color illustration per bill type, per the
              // design (Pay bill #1) — not a flat icon badge.
              ImagePlaceholder(
                // TODO: replace with assets/images/bill_<type>_illustration.png
                assetKey:
                    'bill_${bill.title.split(' ').first.toLowerCase()}_illustration',
                width: 68,
                height: 52,
                borderRadius: BorderRadius.circular(14),
                background: bill.color.withValues(alpha: 0.14),
                foreground: bill.color,
                icon: bill.icon,
              ),
            ],
          ),
        ),
      ),
    );
  }
}