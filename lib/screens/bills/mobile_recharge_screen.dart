import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../core/responsive.dart';
import '../../core/wallet_service.dart';
import '../../data/mock_data.dart';
import '../../widgets/common.dart';
import '../../widgets/primary_button.dart';
import '../shell/main_shell.dart';

const _amountOptions = [100, 200, 500];

class _Beneficiary {
  final String name;
  final String phone;
  const _Beneficiary(this.name, this.phone);
}

const _beneficiaries = [
  _Beneficiary('Emma', '+8564757899'),
  _Beneficiary('Justin', '+8564751122'),
];

/// Mobile Recharge #1 (blank) / #2 (filled) / #3 (Confirm) from the
/// design file.
class MobileRechargeScreen extends StatefulWidget {
  const MobileRechargeScreen({super.key});

  @override
  State<MobileRechargeScreen> createState() => _MobileRechargeScreenState();
}

class _MobileRechargeScreenState extends State<MobileRechargeScreen> {
  bool _accountChosen = false;
  int? _selectedBeneficiary;
  int? _selectedAmount;
  final _phoneController = TextEditingController();
  bool _confirming = false;

  bool get _canConfirm =>
      _accountChosen &&
      _phoneController.text.isNotEmpty &&
      _selectedAmount != null;

  void _selectBeneficiary(int i) {
    setState(() {
      _selectedBeneficiary = i;
      _phoneController.text = _beneficiaries[i].phone;
    });
  }

  void _goToConfirm() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _RechargeConfirmScreen(
          from: MockData.primaryCard.maskedNumber,
          to: _phoneController.text,
          amount: _selectedAmount!.toDouble(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final wallet = WalletService();
    return AnimatedBuilder(
      animation: wallet,
      builder: (context, _) => Scaffold(
        backgroundColor: AppColors.scaffoldBackground,
        appBar: const ScreenHeader(title: 'Mobile prepaid'),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: ResponsiveCenter(
            maxWidth: 480,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => setState(() => _accountChosen = true),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.fieldBackground,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            _accountChosen
                                ? '${MockData.primaryCard.network} ${MockData.primaryCard.maskedNumber}'
                                : 'Choose account / card',
                            style: TextStyle(
                              color: _accountChosen
                                  ? AppColors.textPrimary
                                  : AppColors.textMuted,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: AppColors.textMuted,
                        ),
                      ],
                    ),
                  ),
                ),
                if (_accountChosen) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Available balance : ${WalletService.formatAmount(wallet.balance)}',
                    style: const TextStyle(
                      color: AppColors.primaryPurple,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                Row(
                  children: [
                    const Text(
                      'Directory',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Find beneficiary',
                        style: TextStyle(
                          color: AppColors.primaryPurple,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    _AddBeneficiaryTile(onTap: () {}),
                    const SizedBox(width: 12),
                    for (var i = 0; i < _beneficiaries.length; i++) ...[
                      _BeneficiaryTile(
                        beneficiary: _beneficiaries[i],
                        selected: _selectedBeneficiary == i,
                        onTap: () => _selectBeneficiary(i),
                      ),
                      if (i != _beneficiaries.length - 1)
                        const SizedBox(width: 12),
                    ],
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  'Phone number',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(hintText: 'Phone number'),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Choose amount',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    for (var i = 0; i < _amountOptions.length; i++) ...[
                      Expanded(
                        child: _AmountChip(
                          label: WalletService.formatAmount(
                            _amountOptions[i].toDouble(),
                          ),
                          selected: _selectedAmount == _amountOptions[i],
                          onTap: () => setState(
                            () => _selectedAmount = _amountOptions[i],
                          ),
                        ),
                      ),
                      if (i != _amountOptions.length - 1)
                        const SizedBox(width: 12),
                    ],
                  ],
                ),
                const SizedBox(height: 40),
                PrimaryButton(
                  label: 'Confirm',
                  isLoading: _confirming,
                  onPressed: _canConfirm ? _goToConfirm : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AddBeneficiaryTile extends StatelessWidget {
  final VoidCallback onTap;
  const _AddBeneficiaryTile({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              color: AppColors.fieldBackground,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.add_rounded,
              color: AppColors.textMuted,
              size: 26,
            ),
          ),
        ],
      ),
    );
  }
}

class _BeneficiaryTile extends StatelessWidget {
  final _Beneficiary beneficiary;
  final bool selected;
  final VoidCallback onTap;
  const _BeneficiaryTile({
    required this.beneficiary,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? null : Colors.transparent,
          gradient: selected ? AppColors.buttonGradient : null,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage(
                'assets/images/contact_${beneficiary.name.toLowerCase()}.png',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              beneficiary.name,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12.5,
                color: selected ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AmountChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _AmountChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? null : AppColors.surfaceWhite,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: selected ? AppColors.buttonGradient : null,
            borderRadius: BorderRadius.circular(14),
            border: selected ? null : Border.all(color: AppColors.inputBorder),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

/// Mobile Recharge #3: "Confirm" review step (From / To / Amount).
class _RechargeConfirmScreen extends StatefulWidget {
  final String from;
  final String to;
  final double amount;
  const _RechargeConfirmScreen({
    required this.from,
    required this.to,
    required this.amount,
  });

  @override
  State<_RechargeConfirmScreen> createState() => _RechargeConfirmScreenState();
}

class _RechargeConfirmScreenState extends State<_RechargeConfirmScreen> {
  bool _confirming = false;

  Future<void> _confirm() async {
    setState(() => _confirming = true);
    final success = await WalletService().debit(
      title: 'Mobile recharge for ${widget.to}',
      amount: widget.amount,
      icon: Icons.attach_money_rounded,
      color: AppColors.accentYellow,
    );
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _confirming = false);

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Insufficient balance for this recharge')),
      );
      return;
    }
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainShell()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const ScreenHeader(title: 'Confirm'),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: ResponsiveCenter(
          maxWidth: 480,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Confirm transaction information',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 20),
              const Text(
                'From',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 8),
              _ReadonlyField(widget.from),
              const SizedBox(height: 18),
              const Text(
                'To',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 8),
              _ReadonlyField(widget.to),
              const SizedBox(height: 18),
              const Text(
                'Amount',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 8),
              _ReadonlyField(WalletService.formatAmount(widget.amount)),
              const Spacer(),
              PrimaryButton(
                label: 'Confirm',
                isLoading: _confirming,
                onPressed: _confirm,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReadonlyField extends StatelessWidget {
  final String value;
  const _ReadonlyField(this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.fieldBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}
