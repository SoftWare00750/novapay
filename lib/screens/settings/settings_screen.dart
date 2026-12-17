import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../core/wallet_service.dart';
import '../auth/sign_in_screen.dart';
import 'settings_change_password_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _logOut(BuildContext context) async {
    // Ends the session only — the wallet balance and transaction history
    // stay safely persisted on-device for next time this user signs in.
    await WalletService().signOut();
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const SignInScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final wallet = WalletService();
    return AnimatedBuilder(
      animation: wallet,
      builder: (context, _) => Scaffold(
        backgroundColor: AppColors.scaffoldBackground,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(8, 8, 24, 24),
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
                      'Setting',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Center(
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 42,
                          backgroundImage: AssetImage(
                            'assets/images/profile_photo.png',
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          wallet.userName,
                          style: const TextStyle(
                            color: AppColors.primaryPurple,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      _SettingsTile(
                        icon: Icons.lock_outline_rounded,
                        label: 'Password',
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                const SettingsChangePasswordScreen(),
                          ),
                        ),
                      ),
                      const Divider(height: 1),
                      const _SettingsTile(
                        icon: Icons.language_rounded,
                        label: 'Languages',
                      ),
                      const Divider(height: 1),
                      const _SettingsTile(
                        icon: Icons.info_outline_rounded,
                        label: 'App information',
                      ),
                      const Divider(height: 1),
                      const _SettingsTile(
                        icon: Icons.headset_mic_outlined,
                        label: 'Customer care',
                        trailingText: '1900 8983',
                      ),
                      const Divider(height: 1),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GestureDetector(
                    onTap: () => _logOut(context),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.logout_rounded,
                          color: AppColors.accentRed,
                          size: 20,
                        ),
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
                ),
              ],
            ),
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
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.label,
    this.trailingText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
            ),
            if (trailingText != null)
              Text(
                trailingText!,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 13,
                ),
              )
            else
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textMuted,
              ),
          ],
        ),
      ),
    );
  }
}
