import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/image_placeholder.dart';

class _Message {
  final String title;
  final String preview;
  final String time;
  final IconData icon;
  final Color color;
  final String logoAssetKey;

  const _Message(this.title, this.preview, this.time, this.icon, this.color,
      {required this.logoAssetKey});
}

const _messages = [
  _Message('Bank of America', 'Bank of America : 256486 is the au…', 'Today',
      Icons.account_balance_rounded, AppColors.primaryPurple,
      logoAssetKey: 'logo_bank_of_america'),
  _Message('Account', 'Your account is limited. Please foll…', '12/10',
      Icons.person_rounded, AppColors.accentPink,
      logoAssetKey: 'logo_account'),
  _Message('Alert', 'Your statement is ready for you to…', '11/10',
      Icons.flag_rounded, AppColors.accentBlue,
      logoAssetKey: 'logo_alert'),
  _Message('Paypal', 'Your account has been locked. Ple…', '10/11',
      Icons.attach_money_rounded, AppColors.accentOrange,
      logoAssetKey: 'logo_paypal'),
  _Message('Withdraw', 'Dear customer, 2987456 is your co…', '10/12',
      Icons.account_balance_wallet_rounded, AppColors.accentTeal,
      logoAssetKey: 'logo_withdraw'),
];

/// Message.png: header with back chevron, then a stack of white message
/// cards (icon badge, title, one-line preview, date).
class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                  const Text('Message',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
                ],
              ),
              const SizedBox(height: 18),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.only(left: 8, bottom: 24),
                  itemCount: _messages.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 14),
                  itemBuilder: (context, i) {
                    final m = _messages[i];
                    return Container(
                      padding: const EdgeInsets.all(16),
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
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ImagePlaceholder(
                            // TODO: replace with assets/images/<logoAssetKey>.png
                            assetKey: m.logoAssetKey,
                            width: 44,
                            height: 44,
                            borderRadius: BorderRadius.circular(14),
                            background: m.color,
                            foreground: Colors.white,
                            icon: m.icon,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(m.title,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w700, fontSize: 15)),
                                const SizedBox(height: 3),
                                Text(m.preview,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        color: AppColors.textSecondary, fontSize: 13)),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(m.time,
                              style: const TextStyle(
                                  color: AppColors.textMuted, fontSize: 11.5)),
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