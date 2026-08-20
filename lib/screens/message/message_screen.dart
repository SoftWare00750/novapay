import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class _Message {
  final String title;
  final String preview;
  final String time;
  final IconData icon;
  final Color color;
  final bool unread;

  const _Message(this.title, this.preview, this.time, this.icon, this.color,
      {this.unread = false});
}

const _messages = [
  _Message('Security Alert', 'A new device signed in to your account.', '09:41',
      Icons.shield_rounded, AppColors.accentPink, unread: true),
  _Message('Payment received', 'Jane Cooper sent you \$500.00', 'Yesterday',
      Icons.arrow_downward_rounded, AppColors.accentTeal, unread: true),
  _Message('Bill reminder', 'Your internet bill is due in 3 days.', 'Yesterday',
      Icons.receipt_long_rounded, AppColors.accentOrange),
  _Message('Card update', 'Your virtual card limit was increased.', '2 days ago',
      Icons.credit_card_rounded, AppColors.accentIndigo),
  _Message('Welcome', 'Thanks for joining NovaPay — explore your dashboard.',
      '5 days ago', Icons.celebration_rounded, AppColors.accentBlue),
];

class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Messages',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
              const SizedBox(height: 18),
              Expanded(
                child: ListView.separated(
                  itemCount: _messages.length,
                  separatorBuilder: (_, _) => const Divider(height: 26),
                  itemBuilder: (context, i) {
                    final m = _messages[i];
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: m.color.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(m.icon, color: m.color, size: 22),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(m.title,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w700, fontSize: 14.5)),
                              const SizedBox(height: 3),
                              Text(m.preview,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      color: AppColors.textSecondary, fontSize: 13)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(m.time,
                                style: const TextStyle(
                                    color: AppColors.textMuted, fontSize: 11.5)),
                            if (m.unread) ...[
                              const SizedBox(height: 8),
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: AppColors.primaryPurple,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          ],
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
