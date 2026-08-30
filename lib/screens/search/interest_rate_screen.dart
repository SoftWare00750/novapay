import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/app_bottom_nav.dart';
import '../shell/main_shell.dart';

class _RateRow {
  final String kind;
  final String deposit;
  final String rate;
  const _RateRow(this.kind, this.deposit, this.rate);
}

const _rows = [
  _RateRow('Individual customers', '1m', '4.50%'),
  _RateRow('Corporate customers', '2m', '5.50%'),
  _RateRow('Individual customers', '1m', '4.50%'),
  _RateRow('Corporate customers', '6m', '2.50%'),
  _RateRow('Individual customers', '1m', '4.50%'),
  _RateRow('Corporate customers', '8m', '6.50%'),
  _RateRow('Individual customers', '1m', '4.50%'),
  _RateRow('Individual customers', '1m', '4.50%'),
  _RateRow('Corporate customers', '7m', '6.80%'),
  _RateRow('Individual customers', '1m', '4.50%'),
  _RateRow('Individual customers', '12m', '5.90%'),
  _RateRow('Individual customers', '1m', '4.50%'),
];

/// Interest Rate.png: a plain 3-column table (Interest kind / Deposit / Rate).
class InterestRateScreen extends StatelessWidget {
  const InterestRateScreen({super.key});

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
                    icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
                  ),
                  const SizedBox(width: 4),
                  const Text('Interest rate',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
                ],
              ),
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text('Interest kind',
                          style: TextStyle(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600)),
                    ),
                    Expanded(
                      child: Text('Deposit',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600)),
                    ),
                    Expanded(
                      child: Text('Rate',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: _rows.length,
                  separatorBuilder: (_, _) => const Divider(height: 24),
                  itemBuilder: (context, i) {
                    final r = _rows[i];
                    return Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text(r.kind,
                              style: const TextStyle(fontWeight: FontWeight.w500)),
                        ),
                        Expanded(
                          child: Text(r.deposit, textAlign: TextAlign.center),
                        ),
                        Expanded(
                          child: Text(
                            r.rate,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              color: AppColors.primaryPurple,
                              fontWeight: FontWeight.w700,
                            ),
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
