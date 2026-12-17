import '../../core/wallet_service.dart';
import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class _PaymentEntry {
  final String month;
  final String date;
  final bool successful;
  final String company;
  final String amount;
  const _PaymentEntry(
      this.month, this.date, this.successful, this.company, this.amount);
}

const _billTypes = ['Electric', 'Water', 'Internet'];

const _entriesByType = {
  'Electric': [
    _PaymentEntry('October', '30/10/2019', true, 'City Power Co.', '\$50'),
    _PaymentEntry('September', '30/09/2019', true, 'City Power Co.', '\$50'),
    _PaymentEntry('August', '30/08/2019', true, 'City Power Co.', '\$50'),
  ],
  'Water': [
    _PaymentEntry('October', '30/10/2019', true, 'Metro Water', '\$50'),
    _PaymentEntry('September', '30/09/2019', true, 'Metro Water', '\$50'),
  ],
  'Internet': [
    _PaymentEntry('October', '30/10/2019', false, 'Capi Telecom', '\$50'),
    _PaymentEntry('September', '30/09/2019', true, 'Capi Telecom', '\$50'),
    _PaymentEntry('August', '30/08/2019', true, 'Capi Telecom', '\$50'),
    _PaymentEntry('July', '30/07/2019', true, 'Capi Telecom', '\$50'),
    _PaymentEntry('June', '30/06/2019', true, 'Capi Telecom', '\$50'),
  ],
};

/// Payment history.png: Electric / Water / Internet filter pills, then a
/// monthly list of payment cards.
class PaymentHistoryScreen extends StatefulWidget {
  const PaymentHistoryScreen({super.key});

  @override
  State<PaymentHistoryScreen> createState() => _PaymentHistoryScreenState();
}

class _PaymentHistoryScreenState extends State<PaymentHistoryScreen> {
  String _selected = 'Internet';

  @override
  Widget build(BuildContext context) {
    final entries = _entriesByType[_selected]!;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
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
                  const Text('Payment history',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
                ],
              ),
              const SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  children: [
                    for (final type in _billTypes) ...[
                      _FilterPill(
                        label: type,
                        selected: _selected == type,
                        onTap: () => setState(() => _selected = type),
                      ),
                      const SizedBox(width: 10),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.only(left: 16, bottom: 24),
                  itemCount: entries.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 14),
                  itemBuilder: (context, i) {
                    final e = entries[i];
                    return Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceWhite,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(e.month,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w700, fontSize: 16)),
                              ),
                              Text(e.date,
                                  style: const TextStyle(
                                      color: AppColors.textMuted, fontSize: 12.5)),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Status',
                                        style: TextStyle(
                                            color: AppColors.textSecondary, fontSize: 12.5)),
                                    const SizedBox(height: 4),
                                    Text(
                                      e.successful ? 'Successfully' : 'Unsuccessfully',
                                      style: TextStyle(
                                        color: e.successful
                                            ? AppColors.primaryPurple
                                            : AppColors.accentRed,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  const Text('Amount',
                                      style: TextStyle(
                                          color: AppColors.textSecondary, fontSize: 12.5)),
                                  const SizedBox(height: 4),
                                  Text(WalletService.money(e.amount),
                                      style: const TextStyle(
                                          color: AppColors.primaryPurple,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 13.5)),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Text('Company',
                                  style: TextStyle(
                                      color: AppColors.textSecondary, fontSize: 12.5)),
                              const SizedBox(width: 8),
                              Text(e.company,
                                  style: const TextStyle(
                                      color: AppColors.primaryPurple,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13.5)),
                            ],
                          ),
                        ],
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

class _FilterPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _FilterPill({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? null : AppColors.fieldBackground,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            gradient: selected ? AppColors.buttonGradient : null,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(label,
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : AppColors.textPrimary)),
        ),
      ),
    );
  }
}
