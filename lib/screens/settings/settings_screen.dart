import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../data/mock_data.dart';
import '../../widgets/common.dart';
import '../auth/sign_in_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Setting',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
              const SizedBox(height: 24),
              Center(
                child: Column(
                  children: [
                    const InitialsAvatar(
                      initials: 'GS',
                      color: AppColors.primaryPurple,
                      radius: 42,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      MockData.currentUserName,
                      style: const TextStyle(
                        color: AppColors.primaryPurple,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              _SettingsTile(icon: Icons.lock_outline_rounded, label: 'Password'),
              const Divider(height: 1),
              _SettingsTile(icon: Icons.language_rounded, label: 'Languages'),
              const Divider(height: 1),
              _SettingsTile(icon: Icons.info_outline_rounded, label: 'App information'),
              const Divider(height: 1),
              _SettingsTile(
                icon: Icons.headset_mic_outlined,
                label: 'Customer care',
                trailingText: '1900 8983',
              ),
              const Divider(height: 1),
              _SettingsTile(
                icon: Icons.notifications_none_rounded,
                label: 'Notifications',
              ),
              const Divider(height: 1),
              const SizedBox(height: 28),
              GestureDetector(
                onTap: () => Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const SignInScreen()),
                  (route) => false,
                ),
                child: const Row(
                  children: [
                    Icon(Icons.logout_rounded, color: AppColors.accentRed, size: 20),
                    SizedBox(width: 14),
                    Text(
                      'Log out',
                      style: TextStyle(
                        color: AppColors.accentRed,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? trailingText;

  const _SettingsTile({required this.icon, required this.label, this.trailingText});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          children: [
            Icon(icon, size: 20, color: AppColors.textSecondary),
            const SizedBox(width: 16),
            Expanded(
              child: Text(label, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14.5)),
            ),
            if (trailingText != null)
              Text(trailingText!, style: const TextStyle(color: AppColors.textMuted, fontSize: 13))
            else
              const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}
