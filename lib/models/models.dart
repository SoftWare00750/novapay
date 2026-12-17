import 'package:flutter/material.dart';
import '../core/icon_registry.dart';

/// A bank/debit card belonging to the user.
class BankCard {
  final String holderName;

  /// Card tier/plan label shown under the holder name, e.g. "OverBridge
  /// Expert" or "Amazon Platinium".
  final String tier;
  final String cardNumber;
  final String expiryDate;
  final double balance;
  final String network; // VISA, Mastercard...
  final Color start;
  final Color end;

  /// Color of the soft decorative blob in the card's top-right corner.
  final Color blobColor;

  const BankCard({
    required this.holderName,
    required this.tier,
    required this.cardNumber,
    required this.expiryDate,
    required this.balance,
    required this.network,
    required this.start,
    required this.end,
    this.blobColor = const Color(0xFF52D5BA),
  });

  /// Partial mask that keeps the first and last 4 digits visible, grouped
  /// like "4756 •••• •••• 9018" — matches the card design.
  String get maskedNumber {
    final digits = cardNumber.replaceAll(RegExp(r'\s'), '');
    final first4 = digits.substring(0, 4);
    final last4 = digits.substring(digits.length - 4);
    return '$first4 •••• •••• $last4';
  }

  String get shortMasked {
    final last4 = cardNumber.substring(cardNumber.length - 4);
    return '**** $last4';
  }
}

/// A person the user can transfer money to.
class Contact {
  final String name;
  final String accountNumber;
  final String phone;
  final Color avatarColor;

  const Contact({
    required this.name,
    required this.accountNumber,
    required this.phone,
    required this.avatarColor,
  });

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
        .toUpperCase();
  }

  String get maskedAccount {
    if (accountNumber.length < 8) return accountNumber;
    final start = accountNumber.substring(0, 4);
    final end = accountNumber.substring(accountNumber.length - 4);
    return '$start **** **** $end';
  }
}

enum TxType { credit, debit }

enum TxStatus { successful, unsuccessful, pending }

/// A single transaction / activity entry.
///
/// Instances are created either from the bundled mock dataset (used only as
/// placeholder/demo content) or by [WalletService], which persists them to
/// on-device storage as the record of a real in-app transaction.
class TransactionItem {
  final String id;
  final String title;
  final String group; // Today, Yesterday, date label...
  final TxStatus status;
  final TxType type;
  final double amount;
  final IconData icon;
  final Color color;
  final DateTime date;

  TransactionItem({
    String? id,
    required this.title,
    required this.group,
    required this.status,
    required this.type,
    required this.amount,
    required this.icon,
    required this.color,
    DateTime? date,
  })  : id = id ?? DateTime.now().microsecondsSinceEpoch.toString(),
        date = date ?? DateTime.now();

  const TransactionItem.constant({
    required this.id,
    required this.title,
    required this.group,
    required this.status,
    required this.type,
    required this.amount,
    required this.icon,
    required this.color,
    required this.date,
  });

  String get statusLabel {
    switch (status) {
      case TxStatus.successful:
        return 'Successfully';
      case TxStatus.unsuccessful:
        return 'Unsuccessfully';
      case TxStatus.pending:
        return 'Pending';
    }
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'group': group,
        'status': status.index,
        'type': type.index,
        'amount': amount,
        'icon': AppIcons.keyOf(icon),
        'color': color.toARGB32(),
        'date': date.toIso8601String(),
      };

  factory TransactionItem.fromJson(Map<String, dynamic> json) {
    return TransactionItem(
      id: json['id'] as String?,
      title: json['title'] as String,
      group: json['group'] as String,
      status: TxStatus.values[json['status'] as int],
      type: TxType.values[json['type'] as int],
      amount: (json['amount'] as num).toDouble(),
      icon: AppIcons.iconOf(json['icon']),
      color: Color(json['color'] as int),
      date: DateTime.parse(json['date'] as String),
    );
  }
}

/// A billing category (electric, water, internet...).
class BillType {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const BillType({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}

/// A single home-screen quick action grid item.
class QuickAction {
  final String label;
  final IconData icon;
  final Color color;

  const QuickAction({
    required this.label,
    required this.icon,
    required this.color,
  });
}