import '../../core/wallet_service.dart';
import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/image_placeholder.dart';

class _Merchant {
  final String assetKey;
  final String name;
  final String category;
  final String amount;
  const _Merchant(this.assetKey, this.name, this.category, this.amount);
}

const _merchants = [
  _Merchant('logo_netflix', 'Netflix', 'Entertainment', '- \$10'),
  _Merchant('contact_maria', 'Maria Charles', 'Card transfer', '- \$100'),
  _Merchant('logo_walmart', 'Walmart', 'Groceries and supermarkets', '- \$50'),
];

/// Transactions history.png: "Recent Transactions" card with a search
/// icon, then a repeating list of merchant rows.
class TransactionsHistoryScreen extends StatelessWidget {
  const TransactionsHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // The design repeats the same 3 merchants ~4 times to fill the card.
    final rows = List.generate(12, (i) => _merchants[i % _merchants.length]);

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surfaceWhite,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 16),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text('Recent Transactions',
                          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                    ),
                    const Icon(Icons.search_rounded, color: AppColors.textMuted),
                  ],
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView.separated(
                    itemCount: rows.length,
                    separatorBuilder: (_, _) => const Divider(height: 26),
                    itemBuilder: (context, i) {
                      final m = rows[i];
                      return Row(
                        children: [
                          CircleAvatar(
                          radius: 22,
                             backgroundImage: AssetImage('assets/images/${m.assetKey}.png'),
                                   ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(m.name,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w700, fontSize: 14.5)),
                                const SizedBox(height: 3),
                                Text(m.category,
                                    style: const TextStyle(
                                        color: AppColors.textSecondary, fontSize: 12.5)),
                              ],
                            ),
                          ),
                          Text(WalletService.money(m.amount),
                              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                        ],
                      );
                    },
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
