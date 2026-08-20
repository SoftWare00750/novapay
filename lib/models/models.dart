import 'package:flutter/material.dart';

/// A bank/debit card belonging to the user.
class BankCard {
  final String holderName;
  final String cardNumber;
  final String expiryDate;
  final double balance;
  final String network; // VISA, Mastercard...
  final Color start;
  final Color end;

  const BankCard({
    required this.holderName,
    required this.cardNumber,
    required this.expiryDate,
    required this.balance,
    required this.network,
    required this.start,
    required this.end,
  });

  String get maskedNumber {
    final last4 = cardNumber.substring(cardNumber.length - 4);
    return '**** **** **** $last4';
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
class TransactionItem {
  final String title;
  final String group; // Today, Yesterday, date label...
  final TxStatus status;
  final TxType type;
  final double amount;
  final IconData icon;
  final Color color;

  const TransactionItem({
    required this.title,
    required this.group,
    required this.status,
    required this.type,
    required this.amount,
    required this.icon,
    required this.color,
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
