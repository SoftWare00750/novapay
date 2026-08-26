import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/responsive.dart';
import '../../core/wallet_service.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../widgets/balance_card.dart';
import '../../widgets/common.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  bool _cardActive = true;

  @override
  Widget build(BuildContext context) {
    final card = MockData.primaryCard;
    final wallet = WalletService();
    return AnimatedBuilder(
      animation: wallet,
      builder: (context, _) => Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const ScreenHeader(title: 'Account'),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          responsiveValue(context, mobile: 24.0, tablet: 36.0, desktop: 48.0),
          8,
          responsiveValue(context, mobile: 24.0, tablet: 36.0, desktop: 48.0),
          24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: responsiveValue<double>(context, mobile: double.infinity, tablet: 460, desktop: 520),
              ),
              child: BalanceCard(
                card: card,
                balanceOverride: wallet.balance,
                holderNameOverride: wallet.userName,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _cardActive ? 'Card is active' : 'Card is frozen',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Switch(
                  value: _cardActive,
                  activeThumbColor: AppColors.primaryPurple,
                  onChanged: (v) => setState(() => _cardActive = v),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const SectionLabel('DETAIL INFORMATION', spaced: true),
            const SizedBox(height: 14),
            _InfoField(label: 'Name', value: wallet.userName),
            const SizedBox(height: 14),
            _InfoField(label: 'Phone Number', value: wallet.userPhone),
            const SizedBox(height: 14),
            _InfoField(label: 'E-mail', value: wallet.userEmail),
            const SizedBox(height: 14),
            const _InfoField(label: 'Home Address', value: 'Thamrin Ave 17, Bali, Korea'),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),
            const SectionLabel('OTHER CARDS', spaced: true),
            const SizedBox(height: 14),
            _OtherCardsLayout(cards: MockData.cards.skip(1).toList()),
          ],
        ),
      ),
      ),
    );
  }
}

class _OtherCardsLayout extends StatelessWidget {
  final List<BankCard> cards;
  const _OtherCardsLayout({required this.cards});

  @override
  Widget build(BuildContext context) {
    final device = deviceTypeOf(context);
    if (device == DeviceType.mobile) {
      return Column(
        children: cards
            .map((c) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _MiniCardTile(card: c),
                ))
            .toList(),
      );
    }
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 14,
      crossAxisSpacing: 14,
      childAspectRatio: 2.6,
      children: cards.map((c) => _MiniCardTile(card: c)).toList(),
    );
  }
}

class _InfoField extends StatelessWidget {
  final String label;
  final String value;
  const _InfoField({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.fieldBackground,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ),
      ],
    );
  }
}

class _MiniCardTile extends StatelessWidget {
  final BankCard card;
  const _MiniCardTile({required this.card});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [card.start, card.end]),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.credit_card_rounded, color: Colors.white),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(card.shortMasked,
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                const SizedBox(height: 2),
                Text('Balance: ${WalletService.formatAmount(card.balance)}',
                    style: const TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          Text(card.network,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w700, fontStyle: FontStyle.italic)),
        ],
      ),
    );
  }
}
