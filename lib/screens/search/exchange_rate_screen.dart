import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../widgets/app_bottom_nav.dart';
import '../shell/main_shell.dart';

class _RateEntry {
  final String assetKey;
  final String country;
  final String buy;
  final String sell;
  const _RateEntry(this.assetKey, this.country, this.buy, this.sell);
}

const _rates = [
  _RateEntry('flag_vietnam', 'Vietnam', '1.403', '1.746'),
  _RateEntry('flag_nicaragua', 'Nicaragua', '9.123', '12.09'),
  _RateEntry('flag_korea', 'Korea', '3.704', '5.151'),
  _RateEntry('flag_russia', 'Russia', '116.0', '144.4'),
  _RateEntry('flag_china', 'China', '1.725', '2.234'),
  _RateEntry('flag_portugal', 'Portuguese', '1.403', '1.746'),
  _RateEntry('flag_korea', 'Korea', '3.454', '4.312'),
  _RateEntry('flag_france', 'French', '23.45', '34.56'),
  _RateEntry('flag_nicaragua', 'Nicaragua', '263.1', '300.3'),
  _RateEntry('flag_china', 'China', '1.725', '2.234'),
];

/// Exchange Rate.png: a table of country flag / Buy / Sell rates.
class ExchangeRateScreen extends StatelessWidget {
  const ExchangeRateScreen({super.key});

  void _onNavTap(BuildContext context, int index) {
    if (index == 1) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => MainShell(initialIndex: index)),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      bottomNavigationBar: AppBottomNav(
        currentIndex: 1,
        onTap: (i) => _onNavTap(context, i),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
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
                    'Exchange rate',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        'Country',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Buy',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Sell',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  itemCount: _rates.length,
                  separatorBuilder: (_, _) => const Divider(height: 24),
                  itemBuilder: (context, i) {
                    final r = _rates[i];
                    return Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: Image(
                                  image: AssetImage(
                                    'assets/images/${r.assetKey}.png',
                                  ),
                                  width: 30,
                                  height: 22,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  r.country,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Text(r.buy, textAlign: TextAlign.center),
                        ),
                        Expanded(
                          child: Text(
                            r.sell,
                            textAlign: TextAlign.right,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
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
