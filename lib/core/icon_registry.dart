import 'package:flutter/material.dart';

/// A bounded, tree-shake-safe registry mapping every [IconData] the app
/// ever needs to persist (e.g. on a saved [TransactionItem]) to a stable
/// string key, and back again.
///
/// Rebuilding an [IconData] straight from a serialized int code point, e.g.
/// `IconData(json['icon'] as int, fontFamily: 'MaterialIcons')`, forces
/// Flutter to keep the *entire* Material icon font in release builds
/// because the tree shaker can no longer prove which glyphs are actually
/// used. That's what produces the release-build failure:
///
///   This application cannot tree shake icons fonts. It has non-constant
///   instances of IconData at the following locations: ...
///
/// Every entry below is a literal `Icons.xxx` constant, so the tree shaker
/// can still see exactly which glyphs are used, while we get to save and
/// restore "which icon" as plain string data.
class AppIcons {
  AppIcons._();

  static const Map<String, IconData> _byKey = {
    'gift': Icons.card_giftcard_rounded,
    'cash': Icons.attach_money_rounded,
    'atm': Icons.local_atm_rounded,
    'transfer': Icons.compare_arrows_rounded,
    'bolt': Icons.bolt_rounded,
    'water_drop': Icons.water_drop_rounded,
    'wifi': Icons.wifi_rounded,
    'receipt': Icons.receipt_long_rounded,
    'savings': Icons.savings_rounded,
    'article': Icons.article_rounded,
    'credit_card': Icons.credit_card_rounded,
    'wallet': Icons.account_balance_wallet_rounded,
    'check': Icons.check_rounded,
  };

  static final Map<IconData, String> _byIcon = {
    for (final entry in _byKey.entries) entry.value: entry.key,
  };

  /// Used when an icon key is missing/unrecognised — e.g. data written by
  /// an older app version, or a legacy int code point from before this
  /// registry existed.
  static const IconData fallback = Icons.receipt_long_rounded;

  /// The stable key for [icon], or the fallback key if [icon] isn't
  /// registered here yet (register it above if that happens).
  static String keyOf(IconData icon) => _byIcon[icon] ?? 'receipt';

  /// The registered [IconData] for [key], or [fallback] if [key] is
  /// unknown (including old numeric code points saved before this fix).
  static IconData iconOf(Object? key) {
    if (key is String) return _byKey[key] ?? fallback;
    return fallback;
  }
}