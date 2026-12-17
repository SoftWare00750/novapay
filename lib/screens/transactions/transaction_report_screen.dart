import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/responsive.dart';
import '../../core/wallet_service.dart';
import '../../models/models.dart';
import '../../widgets/common.dart';
import 'transactions_history_screen.dart';

const _monthlySpending = <String, double>{
  'JAN': 380,
  'FEB': 520,
  'MAR': 260,
  'APR': 310,
  'MAY': 560,
  'JUN': 300,
};

/// Top of the Y axis for the monthly spending chart, in whole
/// currency units — matches the "0..600" gridlines in the design.
const double _chartAxisMax = 600;

/// Transaction Report.png (chronological history) and Transaction
/// Report#2.png (Money In/Out + monthly spending chart + budget cards),
/// switched via a simple segmented control.
class TransactionReportScreen extends StatefulWidget {
  const TransactionReportScreen({super.key});

  @override
  State<TransactionReportScreen> createState() => _TransactionReportScreenState();
}

class _TransactionReportScreenState extends State<TransactionReportScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final wallet = WalletService();
    return AnimatedBuilder(
      animation: wallet,
      builder: (context, _) => Scaffold(
        backgroundColor: AppColors.scaffoldBackground,
        appBar: const ScreenHeader(title: 'Transaction report'),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Row(
                children: [
                  Expanded(
                    child: _TabChip(
                      label: 'History',
                      selected: _tab == 0,
                      onTap: () => setState(() => _tab = 0),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _TabChip(
                      label: 'Analytics',
                      selected: _tab == 1,
                      onTap: () => setState(() => _tab = 1),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: _tab == 0 ? _HistoryView(wallet: wallet) : const _AnalyticsView(),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _TabChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? null : AppColors.fieldBackground,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: selected ? AppColors.buttonGradient : null,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(label,
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : AppColors.textSecondary)),
        ),
      ),
    );
  }
}

class _HistoryView extends StatelessWidget {
  final WalletService wallet;
  const _HistoryView({required this.wallet});

  @override
  Widget build(BuildContext context) {
    final items = wallet.transactions;
    if (items.isEmpty) return const _EmptyTransactions();

    final grouped = <String, List<TransactionItem>>{};
    for (final tx in items) {
      grouped.putIfAbsent(tx.group, () => []).add(tx);
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            responsiveValue(context, mobile: 24.0, tablet: 32.0, desktop: 32.0),
            4,
            responsiveValue(context, mobile: 24.0, tablet: 32.0, desktop: 32.0),
            24,
          ),
          children: [
            ...grouped.entries.expand((entry) {
              return [
                Padding(
                  padding: const EdgeInsets.only(bottom: 10, top: 12),
                  child: SectionLabel(entry.key),
                ),
                ...entry.value.map((tx) => _TxRow(tx: tx)),
              ];
            }),
            const SizedBox(height: 8),
            Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const TransactionsHistoryScreen()),
                ),
                child: const Text('View recent transactions',
                    style: TextStyle(
                        color: AppColors.primaryPurple, fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyTransactions extends StatelessWidget {
  const _EmptyTransactions();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.receipt_long_rounded,
              size: 56, color: AppColors.textMuted.withValues(alpha: 0.5)),
          const SizedBox(height: 12),
          const Text('No transactions yet',
              style: TextStyle(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _TxRow extends StatelessWidget {
  final TransactionItem tx;
  const _TxRow({required this.tx});

  @override
  Widget build(BuildContext context) {
    final isCredit = tx.type == TxType.credit;
    final amountColor = isCredit ? AppColors.primaryPurple : AppColors.accentRed;
    final statusColor = tx.status == TxStatus.successful
        ? AppColors.textSecondary
        : AppColors.accentRed;

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: tx.color.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(tx.icon, color: tx.color, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tx.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5)),
                const SizedBox(height: 3),
                StatusChip(label: tx.statusLabel, color: statusColor),
              ],
            ),
          ),
          Text(
            '${isCredit ? '+' : '-'} ${WalletService.formatAmount(tx.amount)}',
            style: TextStyle(fontWeight: FontWeight.w700, color: amountColor),
          ),
        ],
      ),
    );
  }
}

/// Transaction Report#2: Money In / Money Out summary cards, a monthly
/// spending bar chart, and In/Out-of-budget cards.
class _AnalyticsView extends StatelessWidget {
  const _AnalyticsView();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      children: [
        Row(
          children: [
            Expanded(
              child: _SummaryCard(
                label: 'Money In',
                value: '+ \$3,456.98',
                dark: false,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _SummaryCard(
                label: 'Money Out',
                value: '- \$567.25',
                dark: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: BorderRadius.circular(22),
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
              const Text('Monthly Spending',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
              const SizedBox(height: 18),
              Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Y axis labels: 600 down to 0.
                  SizedBox(
                    width: 26,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        for (int v = _chartAxisMax.toInt(); v >= 0; v -= 100)
                          Text('$v',
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                  fontSize: 9.5, color: AppColors.textMuted)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SizedBox(
                      height: 160,
                      child: Stack(
                        children: [
                          // Horizontal gridlines, one per axis label.
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              for (int v = _chartAxisMax.toInt(); v >= 0; v -= 100)
                                Container(height: 1, color: AppColors.divider),
                            ],
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: _monthlySpending.entries.map((e) {
                              final heightFraction = e.value / _chartAxisMax;
                              return Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 6),
                                  child: FractionallySizedBox(
                                    heightFactor: heightFraction,
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            AppColors.primaryBlue,
                                            AppColors.primaryPurple,
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const SizedBox(width: 34),
                  Expanded(
                    child: Row(
                      children: _monthlySpending.keys
                          .map((label) => Expanded(
                                child: Text(
                                  label,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      fontSize: 10.5, color: AppColors.textMuted),
                                ),
                              ))
                          .toList(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _BudgetCard(
          title: 'In Budget',
          subtitle: 'Shopping',
          value: '\$50.00 / \$100.00',
          dark: false,
        ),
        const SizedBox(height: 14),
        _BudgetCard(
          title: 'Out of Budget',
          subtitle: 'Subscriptions',
          value: '\$50.00 / \$100.00',
          dark: true,
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String label;
  final String value;
  final bool dark;
  const _SummaryCard({required this.label, required this.value, required this.dark});

  @override
  Widget build(BuildContext context) {
    final valueColor = dark ? Colors.white : AppColors.textPrimary;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: dark
            ? const LinearGradient(
                colors: [AppColors.primaryBlue, AppColors.primaryPurple])
            : null,
        color: dark ? null : AppColors.fieldBackground,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(
                  fontSize: 13, color: dark ? Colors.white70 : AppColors.textSecondary)),
          const SizedBox(height: 8),
          Row(
            children: [
              Flexible(
                child: Text(WalletService.money(value),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 17, fontWeight: FontWeight.w700, color: valueColor)),
              ),
              const SizedBox(width: 6),
              Icon(Icons.trending_up_rounded, size: 16, color: valueColor),
            ],
          ),
        ],
      ),
    );
  }
}

class _BudgetCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String value;
  final bool dark;
  const _BudgetCard(
      {required this.title, required this.subtitle, required this.value, required this.dark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: dark
            ? null
            : const LinearGradient(
                colors: [AppColors.primaryBlue, AppColors.primaryPurple]),
        color: dark ? AppColors.textMuted.withValues(alpha: 0.5) : null,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 12.5)),
              ],
            ),
          ),
          Text(WalletService.money(value),
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
        ],
      ),
    );
  }
}