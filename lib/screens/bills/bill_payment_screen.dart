import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/responsive.dart';
import '../../core/wallet_service.dart';
import '../../models/models.dart';
import '../../widgets/common.dart';
import '../../widgets/primary_button.dart';

class BillPaymentScreen extends StatefulWidget {
  final BillType bill;
  const BillPaymentScreen({super.key, required this.bill});

  @override
  State<BillPaymentScreen> createState() => _BillPaymentScreenState();
}

class _BillPaymentScreenState extends State<BillPaymentScreen> {
  final _idController = TextEditingController(text: '8812340098');
  static const double _amountDue = 48.00;
  bool _paying = false;

  Future<void> _pay() async {
    setState(() => _paying = true);

    final success = await WalletService().debit(
      title: widget.bill.title,
      amount: _amountDue,
      icon: widget.bill.icon,
      color: widget.bill.color,
    );
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _paying = false);
    if (!mounted) return;

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Insufficient balance to pay this bill')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${widget.bill.title} paid successfully')),
    );
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _idController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bill = widget.bill;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: ScreenHeader(title: bill.title),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: ResponsiveCenter(
          maxWidth: 480,
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  color: bill.color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Icon(bill.icon, color: bill.color, size: 40),
              ),
            ),
            const SizedBox(height: 28),
            const Text('Customer ID / Meter number',
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
            const SizedBox(height: 8),
            TextField(controller: _idController),
            const SizedBox(height: 20),
            const Text('Amount due',
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
              decoration: BoxDecoration(
                color: AppColors.fieldBackground,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(WalletService.formatAmount(_amountDue),
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
            ),
            const Spacer(),
            PrimaryButton(label: 'Pay now', isLoading: _paying, onPressed: _pay),
          ],
          ),
        ),
      ),
    );
  }
}
