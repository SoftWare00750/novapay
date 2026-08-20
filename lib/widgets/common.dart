import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../models/models.dart';

/// Back arrow + page title, reused on every inner screen
/// (Account, Transfer, Pay bill, Withdraw, Transaction report...).
class ScreenHeader extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;

  const ScreenHeader({super.key, required this.title, this.actions});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
        child: Row(
          children: [
            IconButton(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            ...?actions,
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}

/// A circular initials avatar with a colored background,
/// used in place of network photos for contacts / profile.
class InitialsAvatar extends StatelessWidget {
  final String initials;
  final Color color;
  final double radius;

  const InitialsAvatar({
    super.key,
    required this.initials,
    required this.color,
    this.radius = 24,
  });

  factory InitialsAvatar.forContact(Contact contact, {double radius = 24}) {
    return InitialsAvatar(
      initials: contact.initials,
      color: contact.avatarColor,
      radius: radius,
    );
  }

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: color.withValues(alpha: 0.15),
      child: Text(
        initials,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w700,
          fontSize: radius * 0.62,
        ),
      ),
    );
  }
}

/// Small pill used for status labels (Successfully / Unsuccessfully).
class StatusChip extends StatelessWidget {
  final String label;
  final Color color;
  const StatusChip({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: color,
      ),
    );
  }
}

/// Section title used above lists ("DETAIL INFORMATION", "Choose amount"...).
class SectionLabel extends StatelessWidget {
  final String text;
  final bool spaced;
  const SectionLabel(this.text, {super.key, this.spaced = false});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
        letterSpacing: spaced ? 1.4 : 0,
      ),
    );
  }
}
