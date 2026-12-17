import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';
import 'app_colors.dart';

/// Currency used across the whole app.
/// Demo rate, not a live exchange rate. Balances are stored in Naira.
const double kNairaPerDollar = 1500;

/// Balance every brand-new Nova Pay account is credited with, in Naira.
const double kSignupBonus = 1000.0;

/// Every Nova Pay wallet is backed by the same *generic* virtual card number
/// and expiry — there's no real card issuer here, only a consistent
/// placeholder so the card widget always has something plausible to mask
/// and reveal. Only the cardholder name (the signed-in user's real name)
/// is dynamic.
const String kGenericCardNumber = '4000 1234 5678 9010';
const String kGenericCardExpiry = '12/29';

/// A tiny on-device "backend" for the app.
///
/// There is no remote server: [SharedPreferences] is used as durable local
/// storage for the signed-in user's profile, wallet balance and full
/// transaction history. Every screen that moves money (transfer, withdraw,
/// pay bill, mobile recharge...) goes through this single service, so the
/// balance and history stay consistent and persist across app restarts.
///
/// New users are credited [kSignupBonus] (₦1,000) the first time an account
/// is created on the device, which they can then spend/move as test money.
class WalletService extends ChangeNotifier {
  WalletService._internal();
  static final WalletService instance = WalletService._internal();
  factory WalletService() => instance;

  static const _kBalance = 'novapay.balance';
  static const _kTransactions = 'novapay.transactions';
  static const _kUserName = 'novapay.userName';
  static const _kUserEmail = 'novapay.userEmail';
  static const _kUserPhone = 'novapay.userPhone';
  static const _kLoggedIn = 'novapay.loggedIn';
  static const _kAccountCreated = 'novapay.accountCreated';

  SharedPreferences? _prefs;

  bool _isUsd = false;
  String get currencySymbol => _isUsd ? r'$' : '₦';

  /// Converts an amount typed in the display currency to Naira.
  double toNaira(double value) => _isUsd ? value * kNairaPerDollar : value;

  Future<void> toggleCurrency() async {
    _isUsd = !_isUsd;
    notifyListeners();
    await _prefs?.setBool('novapay.isUsd', _isUsd);
  }

  /// Re-formats dollar sample text such as "- $50" in the chosen currency.
  static String money(String text) => text.replaceAllMapped(
      RegExp(r'\$([\d,]+(\.\d+)?)'),
      (m) => formatAmount(
          double.parse(m[1]!.replaceAll(',', '')) * kNairaPerDollar));
  bool _ready = false;
  bool get isReady => _ready;

  double _balance = 0;
  double get balance => _balance;

  String _userName = 'Gega Smith';
  String get userName => _userName;

  String _userEmail = 'yourmail@mail.com';
  String get userEmail => _userEmail;

  String _userPhone = '+234 801 234 5678';
  String get userPhone => _userPhone;

  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  final List<TransactionItem> _transactions = [];

  /// Newest-first list of every persisted transaction.
  List<TransactionItem> get transactions => List.unmodifiable(_transactions);

  /// Loads everything from disk. Safe to call multiple times; only the
  /// first call actually hits [SharedPreferences].
  Future<void> init() async {
    if (_ready) return;
    _prefs = await SharedPreferences.getInstance();
    final prefs = _prefs!;

    _balance = prefs.getDouble(_kBalance) ?? 0;
    _userName = prefs.getString(_kUserName) ?? _userName;
    _userEmail = prefs.getString(_kUserEmail) ?? _userEmail;
    _userPhone = prefs.getString(_kUserPhone) ?? _userPhone;
    _isLoggedIn = prefs.getBool(_kLoggedIn) ?? false;
    _isUsd = prefs.getBool('novapay.isUsd') ?? false;

    final raw = prefs.getStringList(_kTransactions) ?? const [];
    _transactions
      ..clear()
      ..addAll(raw.map((s) => TransactionItem.fromJson(
          jsonDecode(s) as Map<String, dynamic>)));
    _sortTransactions();

    _ready = true;
    notifyListeners();
  }

  bool get _hasAccount => _prefs?.getBool(_kAccountCreated) ?? false;

  /// Creates the local account for a brand-new user: stores their profile
  /// and, the very first time this runs on the device, grants the
  /// ₦1,000 signup bonus as test money.
  Future<void> createAccount({
    required String name,
    String? email,
    String? phone,
  }) async {
    await init();
    final prefs = _prefs!;

    if (name.trim().isNotEmpty) _userName = name.trim();
    if (email != null && email.trim().isNotEmpty) _userEmail = email.trim();
    if (phone != null && phone.trim().isNotEmpty) _userPhone = phone.trim();

    await prefs.setString(_kUserName, _userName);
    await prefs.setString(_kUserEmail, _userEmail);
    await prefs.setString(_kUserPhone, _userPhone);

    if (!_hasAccount) {
      _balance = kSignupBonus;
      await prefs.setDouble(_kBalance, _balance);
      await prefs.setBool(_kAccountCreated, true);
      await _addTransaction(
        title: 'Welcome bonus',
        type: TxType.credit,
        amount: kSignupBonus,
        icon: Icons.card_giftcard_rounded,
        color: AppColors.accentTeal,
        persist: false,
      );
    }

    await _setLoggedIn(true);
    await _persistAll();
  }

  /// Signs the (single, on-device) user back in. Since there's no remote
  /// auth, this simply resumes the existing local session/wallet — creating
  /// one with the signup bonus if none exists yet.
  Future<void> signIn() async {
    await init();
    if (!_hasAccount) {
      await createAccount(name: _userName, email: _userEmail);
      return;
    }
    await _setLoggedIn(true);
  }

  Future<void> signOut() async {
    await init();
    await _setLoggedIn(false);
  }

  Future<void> _setLoggedIn(bool value) async {
    _isLoggedIn = value;
    await _prefs?.setBool(_kLoggedIn, value);
    notifyListeners();
  }

  /// Attempts to deduct [amount] from the balance, recording a debit
  /// transaction on success. Returns false (no state change) if the
  /// balance is insufficient.
  Future<bool> debit({
    required String title,
    required double amount,
    required IconData icon,
    required Color color,
  }) async {
    await init();
    if (amount <= 0) return false;
    if (amount > _balance) return false;

    _balance -= amount;
    await _addTransaction(
      title: title,
      type: TxType.debit,
      amount: amount,
      icon: icon,
      color: color,
    );
    return true;
  }

  /// Credits [amount] to the balance (e.g. incoming transfer, refund).
  Future<void> credit({
    required String title,
    required double amount,
    required IconData icon,
    required Color color,
  }) async {
    await init();
    if (amount <= 0) return;
    _balance += amount;
    await _addTransaction(
      title: title,
      type: TxType.credit,
      amount: amount,
      icon: icon,
      color: color,
    );
  }

  Future<void> _addTransaction({
    required String title,
    required TxType type,
    required double amount,
    required IconData icon,
    required Color color,
    bool persist = true,
  }) async {
    final tx = TransactionItem(
      title: title,
      group: _groupLabel(DateTime.now()),
      status: TxStatus.successful,
      type: type,
      amount: amount,
      icon: icon,
      color: color,
    );
    _transactions.insert(0, tx);
    if (persist) {
      await _persistAll();
    } else {
      notifyListeners();
    }
  }

  Future<void> _persistAll() async {
    final prefs = _prefs;
    if (prefs == null) return;
    await prefs.setDouble(_kBalance, _balance);
    await prefs.setStringList(
      _kTransactions,
      _transactions.map((t) => jsonEncode(t.toJson())).toList(),
    );
    notifyListeners();
  }

  void _sortTransactions() {
    _transactions.sort((a, b) => b.date.compareTo(a.date));
  }

  String _groupLabel(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final that = DateTime(date.year, date.month, date.day);
    final diff = today.difference(that).inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Yesterday';
    return '${that.day}/${that.month}/${that.year}';
  }

  /// Formats an amount with the app currency symbol, e.g. "₦1,000.00".
  static String formatAmount(double amount) {
    final usd = instance._isUsd;
    final fixed = (usd ? amount / kNairaPerDollar : amount).toStringAsFixed(2);
    final parts = fixed.split('.');
    final whole = parts[0];
    final buf = StringBuffer();
    for (int i = 0; i < whole.length; i++) {
      final posFromEnd = whole.length - i;
      buf.write(whole[i]);
      if (posFromEnd > 1 && posFromEnd % 3 == 1) buf.write(',');
    }
    return '${instance.currencySymbol}$buf.${parts[1]}';
  }

  /// Wipes all locally stored wallet/profile data (used for testing/reset).
  Future<void> resetAllData() async {
    await init();
    final prefs = _prefs!;
    await prefs.remove(_kBalance);
    await prefs.remove(_kTransactions);
    await prefs.remove(_kUserName);
    await prefs.remove(_kUserEmail);
    await prefs.remove(_kUserPhone);
    await prefs.remove(_kLoggedIn);
    await prefs.remove(_kAccountCreated);
    _balance = 0;
    _transactions.clear();
    _isLoggedIn = false;
    notifyListeners();
  }
}
