import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/responsive.dart';
import '../../core/wallet_service.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../widgets/common.dart';
import '../../widgets/image_placeholder.dart';
import '../../widgets/primary_button.dart';
import '../shell/main_shell.dart';

const _amountOptions = [100, 200, 500, 700, 1000];

/// Withdraw #1 (blank form) / #2 (amount chosen) / #3 (account picker
/// modal) / #4 (custom amount, empty) / #5 (custom amount filled) / #6
/// (success) — all from the design file.
class WithdrawScreen extends StatefulWidget {
  const WithdrawScreen({super.key});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  BankCard? _selectedCard;
  int? _selectedAmount;
  bool _customSelected = false;
  final _customAmountController = TextEditingController();
  final _phoneController = TextEditingController();
  bool _verifying = false;

  double? get _amount {
    if (_selectedAmount != null) return _selectedAmount!.toDouble();
    if (_customSelected) {
      final typed = double.tryParse(_customAmountController.text);
      return typed == null ? null : WalletService().toNaira(typed);
    }
    return null;
  }

  bool get _canVerify =>
      _selectedCard != null &&
      (_amount ?? 0) > 0 &&
      _phoneController.text.isNotEmpty;

  Future<void> _pickAccount() async {
    final chosen = await showDialog<BankCard>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.35),
      builder: (context) => _ChooseAccountDialog(
        cards: MockData.cards,
        selected: _selectedCard ?? MockData.primaryCard,
      ),
    );
    if (chosen != null) setState(() => _selectedCard = chosen);
  }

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

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const _WithdrawSuccessScreen()),
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _customAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final wallet = WalletService();
    return AnimatedBuilder(
      animation: wallet,
      builder: (context, _) => Scaffold(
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
                  child: ImagePlaceholder(
                    // TODO: replace with assets/images/withdraw_hero.png
                    assetKey: 'withdraw_hero',
                    width: 220,
                    height: 150,
                    borderRadius: BorderRadius.circular(24),
                    icon: Icons.local_atm_rounded,
                  ),
                ),
                const SizedBox(height: 28),
                GestureDetector(
                  onTap: _pickAccount,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                    decoration: BoxDecoration(
                      color: AppColors.fieldBackground,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            _selectedCard == null
                                ? 'Choose account/ card'
                                : '${_selectedCard!.network} ${_selectedCard!.maskedNumber}',
                            style: TextStyle(
                              color: _selectedCard == null
                                  ? AppColors.textMuted
                                  : AppColors.textPrimary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const Icon(Icons.keyboard_arrow_down_rounded,
                            color: AppColors.textMuted),
                      ],
                    ),
                  ),
                ),
                if (_selectedCard != null) ...[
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
                if (_customSelected)
                  TextField(
                    controller: _customAmountController,
                    autofocus: true,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Amount',
                      prefixText: '${WalletService().currencySymbol} ',
                    ),
                  )
                else
                  GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.6,
                    children: [
                      ..._amountOptions.map((amt) => _AmountChip(
                            label: WalletService.formatAmount(amt.toDouble()),
                            selected: _selectedAmount == amt,
                            onTap: () => setState(() {
                              _selectedAmount = amt;
                              _customSelected = false;
                            }),
                          )),
                      _AmountChip(
                        label: 'Other',
                        selected: false,
                        onTap: () => setState(() {
                          _customSelected = true;
                          _selectedAmount = null;
                        }),
                      ),
                    ],
                  ),
                if (_customSelected) ...[
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () => setState(() {
                      _customSelected = false;
                      _customAmountController.clear();
                    }),
                    child: const Text('Choose a preset amount instead'),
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
      ),
    );
  }
}

/// Withdraw #3: "Choose account:" modal with a checkmark against the
/// selected account.
class _ChooseAccountDialog extends StatelessWidget {
  final List<BankCard> cards;
  final BankCard selected;
  const _ChooseAccountDialog({required this.cards, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surfaceWhite,
      insetPadding: const EdgeInsets.symmetric(horizontal: 32),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text('Choose account:',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            for (final card in cards)
              InkWell(
                onTap: () => Navigator.of(context).pop(card),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          card.maskedNumber,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: card.cardNumber == selected.cardNumber
                                ? AppColors.primaryPurple
                                : AppColors.textPrimary,
                          ),
                        ),
                      ),
                      if (card.cardNumber == selected.cardNumber)
                        const Icon(Icons.check_rounded,
                            color: AppColors.primaryPurple, size: 20),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Withdraw #6: full-page success confirmation.
class _WithdrawSuccessScreen extends StatelessWidget {
  const _WithdrawSuccessScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
          child: ResponsiveCenter(
            maxWidth: 460,
            child: Column(
              children: [
                const Spacer(flex: 2),
              Image(
              image: AssetImage('assets/images/withdraw_hero.png'),
                width: 220,
                 height: 150,
  ),
                const SizedBox(height: 28),
                const Text(
                  'Successful withdrawal!',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryPurple,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'You have successfully withdrawn money! Please check the balance in the card management section.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textSecondary, height: 1.5),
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
            ),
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
