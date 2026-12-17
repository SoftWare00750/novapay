import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../core/responsive.dart';
import '../../core/wallet_service.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../widgets/common.dart';
import '../../widgets/primary_button.dart';
import '../shell/main_shell.dart';

enum _Step { code, summary, success }

/// Pay bill #2/#3 (internet-style: company + code) and Pay bill electric
/// #1-#3 (code-only, numeric-keypad style) share this same 3-step shape:
/// enter code → review "All the Bills" breakdown → pay → success.
class BillPaymentScreen extends StatefulWidget {
  final BillType bill;
  const BillPaymentScreen({super.key, required this.bill});

  @override
  State<BillPaymentScreen> createState() => _BillPaymentScreenState();
}

class _BillPaymentScreenState extends State<BillPaymentScreen> {
  _Step _step = _Step.code;
  final _codeController = TextEditingController();
  String? _company;
  bool _checking = false;
  bool _paying = false;

  // Demo fee breakdown, matching the design's numbers structurally.
  static const double _fee = 50;
  static const double _tax = 10;
  double get _total => _fee + _tax;

  bool get _needsCompany => widget.bill.title == 'Internet bill';

  bool get _canCheck =>
      _codeController.text.trim().isNotEmpty &&
      (!_needsCompany || _company != null);

  Future<void> _check() async {
    setState(() => _checking = true);
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() {
      _checking = false;
      _step = _Step.summary;
    });
  }

  Future<void> _pay() async {
    setState(() => _paying = true);
    final success = await WalletService().debit(
      title: widget.bill.title,
      amount: _total,
      icon: widget.bill.icon,
      color: widget.bill.color,
    );
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _paying = false);

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Insufficient balance to pay this bill')),
      );
      return;
    }
    setState(() => _step = _Step.success);
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bill = widget.bill;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: _step == _Step.success
          ? null
          : ScreenHeader(
              title: _step == _Step.code ? 'Pay the bill' : bill.title,
            ),
      body: SafeArea(
        top: _step == _Step.success,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: ResponsiveCenter(
            maxWidth: 480,
            child: switch (_step) {
              _Step.code => _codeStep(),
              _Step.summary => _summaryStep(),
              _Step.success => _successStep(),
            },
          ),
        ),
      ),
    );
  }

  Widget _codeStep() {
    final bill = widget.bill;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.textPrimary.withValues(alpha: 0.06),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_needsCompany) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.fieldBackground,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isExpanded: true,
                      hint: const Text('Choose company'),
                      value: _company,
                      items: const ['NovaNet', 'CityLink', 'FiberOne']
                          .map(
                            (c) => DropdownMenuItem(value: c, child: Text(c)),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _company = v),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
              ],
              Text(
                'Type ${bill.title.toLowerCase()} code',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _codeController,
                keyboardType: TextInputType.number,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(hintText: 'Bill code'),
              ),
              const SizedBox(height: 14),
              const Text(
                'Please enter the correct bill code to check information.',
                style: TextStyle(color: AppColors.textSecondary, height: 1.4),
              ),
              const SizedBox(height: 20),
              PrimaryButton(
                label: 'Check',
                isLoading: _checking,
                onPressed: _canCheck ? _check : null,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _summaryStep() {
    final bill = widget.bill;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Center(
          child: Text(
            '01/10/2019 - 01/11/2019',
            style: TextStyle(color: AppColors.textMuted, fontSize: 12.5),
          ),
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.textPrimary.withValues(alpha: 0.06),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'All the Bills',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 14),
              _row('Name', 'Jackson Maine'),
              _row('Address', '403 East 4th Street, Santa Ana'),
              _row('Phone number', '+8424599721'),
              _row('Code', '#${_codeController.text}'),
              _row('From', '01/10/2019'),
              _row('To', '01/11/2019'),
              const Divider(height: 24),
              _row(
                '${bill.title.split(' ').first} fee',
                WalletService.formatAmount(_fee),
                valueColor: AppColors.primaryPurple,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 6),
                child: Divider(height: 1),
              ),
              _row(
                'Tax',
                WalletService.formatAmount(_tax),
                valueColor: AppColors.primaryPurple,
              ),
              const Divider(height: 24),
              _row(
                'TOTAL',
                WalletService.formatAmount(_total),
                bold: true,
                valueColor: AppColors.accentRed,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.fieldBackground,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  MockData.primaryCard.maskedNumber,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.textMuted,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        PrimaryButton(
          label: 'Pay the bill',
          isLoading: _paying,
          onPressed: _pay,
        ),
      ],
    );
  }

  Widget _row(
    String label,
    String value, {
    bool bold = false,
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: bold ? AppColors.textPrimary : AppColors.textSecondary,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
              fontSize: 13.5,
            ),
          ),
          const Spacer(),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: bold ? 17 : 13.5,
                color: valueColor ?? AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _successStep() {
    final bill = widget.bill;
    return Column(
      children: [
        const Spacer(flex: 2),
        Image(
          image: AssetImage('assets/images/bill_payment_success.png'),
          width: 220,
          height: 160,
        ),
        const SizedBox(height: 28),
        const Text(
          'Transaction successfully!',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryPurple,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          "You've paid your ${bill.title.toLowerCase()}!",
          style: const TextStyle(color: AppColors.textSecondary),
        ),
        const Spacer(flex: 3),
        PrimaryButton(
          label: 'Confirm',
          onPressed: () => Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const MainShell()),
            (route) => false,
          ),
        ),
      ],
    );
  }
}
