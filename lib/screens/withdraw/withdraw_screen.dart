import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/responsive.dart';
import '../../core/wallet_service.dart';
import '../../data/mock_data.dart';
import '../../widgets/common.dart';
import '../../widgets/primary_button.dart';

const _amountOptions = [10, 50, 100, 150, 200];

class WithdrawScreen extends StatefulWidget {
  const WithdrawScreen({super.key});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  int? _selectedAmount;
  bool _customSelected = false;
  final _customAmountController = TextEditingController();
  final _phoneController = TextEditingController();
  bool _verifying = false;

  double? get _amount {
    if (_selectedAmount != null) return _selectedAmount!.toDouble();
    if (_customSelected) return double.tryParse(_customAmountController.text);
    return null;
  }

  bool get _canVerify =>
      (_amount ?? 0) > 0 && _phoneController.text.isNotEmpty;

  Future<void> _verify() async {
    final amount = _amount ?? 0;
    setState(() => _verifying = true);

    final success = await WalletService().debit(
      title: 'Withdrawal to ${_phoneController.text}',
      amount: amount,
      icon: Icons.local_atm_rounded,
      color: AppColors.accentBlue,
    );
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _verifying = false);

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Insufficient balance for this withdrawal')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content:
              Text('Withdrawal of ${WalletService.formatAmount(amount)} successful')),
    );
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _customAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const ScreenHeader(title: 'Withdraw'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: ResponsiveCenter(
          maxWidth: 480,
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  color: AppColors.primaryPurple.withValues(alpha: 0.08),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.local_atm_rounded,
                    color: AppColors.primaryPurple, size: 64),
              ),
            ),
            const SizedBox(height: 28),
            const Text('Choose account / card',
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.fieldBackground,
                borderRadius: BorderRadius.circular(16),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: MockData.primaryCard.shortMasked,
                  items: MockData.cards
                      .map((c) => DropdownMenuItem(
                            value: c.shortMasked,
                            child: Text('${c.network}  ${c.shortMasked}'),
                          ))
                      .toList(),
                  onChanged: (_) {},
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(hintText: 'Phone number'),
            ),
            const SizedBox(height: 20),
            const Text('Choose amount',
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
            const SizedBox(height: 10),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.6,
              children: [
                ..._amountOptions.map((amt) => _AmountChip(
                      label: '$kCurrencySymbol$amt',
                      selected: _selectedAmount == amt,
                      onTap: () => setState(() {
                        _selectedAmount = amt;
                        _customSelected = false;
                      }),
                    )),
                _AmountChip(
                  label: 'Other',
                  selected: _customSelected,
                  onTap: () => setState(() {
                    _customSelected = true;
                    _selectedAmount = null;
                  }),
                ),
              ],
            ),
            if (_customSelected) ...[
              const SizedBox(height: 14),
              TextField(
                controller: _customAmountController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Enter amount',
                  prefixText: '$kCurrencySymbol ',
                ),
              ),
            ],
            const SizedBox(height: 28),
            PrimaryButton(
              label: 'Verify',
              isLoading: _verifying,
              onPressed: _canVerify ? _verify : null,
            ),
          ],
          ),
        ),
      ),
    );
  }
}

class _AmountChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _AmountChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? null : AppColors.surfaceWhite,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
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
