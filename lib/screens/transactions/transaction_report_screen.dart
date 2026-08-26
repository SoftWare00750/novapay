import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/responsive.dart';
import '../../core/wallet_service.dart';
import '../../models/models.dart';
import '../../widgets/common.dart';

class TransactionReportScreen extends StatelessWidget {
  const TransactionReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wallet = WalletService();
    return AnimatedBuilder(
      animation: wallet,
      builder: (context, _) {
        final items = wallet.transactions;
        final grouped = <String, List<TransactionItem>>{};
        for (final tx in items) {
          grouped.putIfAbsent(tx.group, () => []).add(tx);
        }

        return Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          appBar: const ScreenHeader(title: 'Transaction report'),
          body: items.isEmpty
              ? const _EmptyTransactions()
              : Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: ListView(
                      padding: EdgeInsets.fromLTRB(
                        responsiveValue(context, mobile: 24.0, tablet: 32.0, desktop: 32.0),
                        4,
                        responsiveValue(context, mobile: 24.0, tablet: 32.0, desktop: 32.0),
                        24,
                      ),
                      children: grouped.entries.expand((entry) {
                        return [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10, top: 12),
                            child: SectionLabel(entry.key),
                          ),
                          ...entry.value.map((tx) => _TxRow(tx: tx)),
                        ];
                      }).toList(),
                    ),
                  ),
                ),
        );
      },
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
