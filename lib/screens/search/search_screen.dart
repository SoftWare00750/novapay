import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../transfer/transfer_contacts_screen.dart';
import 'branch_screen.dart';
import 'exchange_rate_screen.dart';
import 'interest_rate_screen.dart';

class _SearchEntry {
  final String assetKey;
  final IconData icon;
  final String title;
  final String subtitle;
  final WidgetBuilder builder;
  const _SearchEntry(
    this.assetKey,
    this.icon,
    this.title,
    this.subtitle,
    this.builder,
  );
}

/// Search.png: a hub of four feature cards (not a contacts/text search box).
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final entries = <_SearchEntry>[
      _SearchEntry(
        'branch_illustration',
        Icons.account_balance_rounded,
        'Branch',
        'Search for branch',
        (_) => const BranchScreen(),
      ),
      _SearchEntry(
        'interest_rate_illustration',
        Icons.trending_up_rounded,
        'Interest rate',
        'Search for interest rate',
        (_) => const InterestRateScreen(),
      ),
      _SearchEntry(
        'exchange_rate_illustration',
        Icons.currency_exchange_rounded,
        'Exchange rate',
        'Search for exchange rate',
        (_) => const ExchangeRateScreen(),
      ),
      _SearchEntry(
        'exchange_illustration',
        Icons.people_alt_rounded,
        'Exchange',
        'Exchange amount of money',
        // No dedicated design page for "Exchange" — routes into the
        // existing money-transfer flow, the closest matching feature.
        (_) => const TransferContactsScreen(),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 24, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16, bottom: 18),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'Search',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.only(left: 16, bottom: 24),
                  itemCount: entries.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 16),
                  itemBuilder: (context, i) {
                    final e = entries[i];
                    return Material(
                      color: AppColors.surfaceWhite,
                      borderRadius: BorderRadius.circular(20),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () =>
                            Navigator.of(context)
                                .push(MaterialPageRoute(builder: e.builder)),
                        child: Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.04),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      e.title,
                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      e.subtitle,
                                      style: const TextStyle(
                                        color: AppColors.textSecondary,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Image(
                                image: AssetImage(
                                  'assets/images/${e.assetKey}.png',
                                ),
                                width: 84,
                                height: 64,
                                fit: BoxFit.contain,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
