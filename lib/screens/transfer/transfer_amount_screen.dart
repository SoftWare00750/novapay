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

class TransferAmountScreen extends StatefulWidget {
  final Contact contact;
  const TransferAmountScreen({super.key, required this.contact});

  @override
  State<TransferAmountScreen> createState() => _TransferAmountScreenState();
}

class _TransferAmountScreenState extends State<TransferAmountScreen> {
  final _amountController = TextEditingController(text: '');
  bool _sending = false;

  Future<void> _send() async {
    final amount = double.tryParse(_amountController.text) ?? 0;
    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid amount')),
      );
      return;
    }

    setState(() => _sending = true);
    // Real, persisted debit against the local wallet "backend".
    final success = await WalletService().debit(
      title: 'Transfer to ${widget.contact.name}',
      amount: WalletService().toNaira(amount),
      icon: Icons.compare_arrows_rounded,
      color: AppColors.accentPink,
    );
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _sending = false);

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Insufficient balance for this transfer')),
      );
      return;
    }
    _showSuccess();
  }

  void _showSuccess() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => _TransferSuccessScreen(
          amount: _amountController.text,
          name: widget.contact.name,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final contact = widget.contact;
    final card = MockData.secondaryCard;
    final wallet = WalletService();
    return AnimatedBuilder(
      animation: wallet,
      builder: (context, _) => Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const ScreenHeader(title: 'Transfer money to'),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: ResponsiveCenter(
          maxWidth: 480,
          child: Column(
          children: [
            AvatarImagePlaceholder(
              // TODO: replace with assets/images/contact_${contact.name}.png
              assetKey: 'contact_${contact.name.split(' ').first.toLowerCase()}',
              radius: 34,
            ),
            const SizedBox(height: 12),
            Text(contact.name,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(contact.maskedAccount,
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
            const SizedBox(height: 28),
            IntrinsicWidth(
              child: TextField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w800),
                decoration: InputDecoration(
                  prefixText: '${WalletService().currencySymbol} ',
                  prefixStyle: TextStyle(fontSize: 34, fontWeight: FontWeight.w800),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            const Text('No fee', style: TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 28),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Select your account',
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 16,
                      offset: const Offset(0, 6)),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [card.start, card.end]),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.credit_card_rounded,
                        color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(MockData.primaryCard.shortMasked,
                            style: const TextStyle(fontWeight: FontWeight.w700)),
                        Text('Balance: ${WalletService.formatAmount(wallet.balance)}',
                            style: const TextStyle(
                                color: AppColors.textSecondary, fontSize: 12)),
                      ],
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down_rounded,
                      color: AppColors.textMuted),
                ],
              ),
            ),
            const Spacer(),
            PrimaryButton(label: 'Send', isLoading: _sending, onPressed: _send),
          ],
          ),
        ),
      ),
      ),
    );
  }
}

/// Transfer Money#3: a full success page (not a bottom sheet) with a
/// dotted-confetti check-mark illustration, "View receipt" link, and
/// "Close" button that returns to Home.
class _TransferSuccessScreen extends StatelessWidget {
  final String amount;
  final String name;
  const _TransferSuccessScreen({required this.amount, required this.name});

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
                const Spacer(flex: 3),
                SizedBox(
                  width: 140,
                  height: 140,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Scattered confetti dots/squiggles around the check
                      // (kept as drawn decoration, per the design).
                      const Positioned(top: 6, left: 46, child: _Dot(9)),
                      const Positioned(top: 24, right: 4, child: _Dot(7)),
                      const Positioned(bottom: 30, left: 0, child: _Dot(7)),
                      const Positioned(bottom: 10, right: 20, child: _Dot(9)),
                      ImagePlaceholder(
                        // TODO: replace with assets/images/transfer_success.png
                        assetKey: 'transfer_success',
                        width: 84,
                        height: 84,
                        shape: BoxShape.circle,
                        icon: Icons.check_rounded,
                        iconSize: 40,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  '${WalletService().currencySymbol} ${double.tryParse(amount)?.toStringAsFixed(0) ?? amount} has been sent to ${name.split(' ').first}!',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                ),
                const Spacer(flex: 4),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'View receipt',
                    style: TextStyle(
                      color: AppColors.primaryPurple,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                PrimaryButton(
                  label: 'Close',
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

class _Dot extends StatelessWidget {
  final double size;
  const _Dot(this.size);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.primaryPurple,
        shape: BoxShape.circle,
      ),
    );
  }
}