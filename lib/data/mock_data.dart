import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../models/models.dart';

class MockData {
  MockData._();

  static const currentUserName = 'Gega Smith';

  static const primaryCard = BankCard(
    holderName: 'Gega Smith',
    cardNumber: '4756123456789018',
    expiryDate: '02/30',
    balance: 3469.52,
    network: 'VISA',
    start: AppColors.cardNavyDark,
    end: AppColors.primaryPurple,
  );

  static const secondaryCard = BankCard(
    holderName: 'Gega Smith',
    cardNumber: '5300123456782236',
    expiryDate: '11/28',
    balance: 5300.00,
    network: 'Mastercard',
    start: AppColors.accentRed,
    end: AppColors.accentOrange,
  );

  static final List<BankCard> cards = [primaryCard, secondaryCard];

  static final quickActions = <QuickAction>[
    const QuickAction(
        label: 'Account\nand Card',
        icon: Icons.account_balance_wallet_rounded,
        color: AppColors.accentIndigo),
    const QuickAction(
        label: 'Transfer', icon: Icons.compare_arrows_rounded, color: AppColors.accentPink),
    const QuickAction(
        label: 'Withdraw', icon: Icons.local_atm_rounded, color: AppColors.accentBlue),
    const QuickAction(
        label: 'Mobile\nrecharge', icon: Icons.attach_money_rounded, color: AppColors.accentYellow),
    const QuickAction(
        label: 'Pay the\nbill', icon: Icons.receipt_long_rounded, color: AppColors.accentTeal),
    const QuickAction(
        label: 'Credit\ncard', icon: Icons.credit_card_rounded, color: AppColors.accentOrange),
    const QuickAction(
        label: 'Transaction\nreport', icon: Icons.article_rounded, color: AppColors.accentIndigo),
  ];

  static final List<Contact> contacts = [
    const Contact(name: 'Jane Cooper', accountNumber: '3246123443422', phone: '+62 812 3456 7890', avatarColor: AppColors.accentBlue),
    const Contact(name: 'Wade Warren', accountNumber: '5512882231190', phone: '+62 813 1122 3344', avatarColor: AppColors.accentOrange),
    const Contact(name: 'Esther Howard', accountNumber: '7712340098812', phone: '+62 815 9988 7766', avatarColor: AppColors.accentTeal),
    const Contact(name: 'Cameron Williamson', accountNumber: '9081726354192', phone: '+62 817 4455 6677', avatarColor: AppColors.accentPink),
    const Contact(name: 'Brooklyn Simmons', accountNumber: '6623451178823', phone: '+62 819 2233 4455', avatarColor: AppColors.accentIndigo),
    const Contact(name: 'Leslie Alexander', accountNumber: '1123456789012', phone: '+62 821 6677 8899', avatarColor: AppColors.accentGreen),
    const Contact(name: 'Jenny Wilson', accountNumber: '4456781239087', phone: '+62 822 3344 5566', avatarColor: AppColors.accentRed),
    const Contact(name: 'Guy Hawkins', accountNumber: '8890123456712', phone: '+62 823 7788 9900', avatarColor: AppColors.accentBlue),
    const Contact(name: 'Jacob Jones', accountNumber: '2234567890123', phone: '+62 824 1122 3344', avatarColor: AppColors.accentOrange),
  ];

  static final List<BillType> bills = [
    const BillType(title: 'Electric bill', subtitle: 'Pay electric bill this month', icon: Icons.bolt_rounded, color: AppColors.accentOrange),
    const BillType(title: 'Water bill', subtitle: 'Pay water bill this month', icon: Icons.water_drop_rounded, color: AppColors.accentBlue),
    const BillType(title: 'Internet bill', subtitle: 'Pay internet bill this month', icon: Icons.wifi_rounded, color: AppColors.accentPink),
    const BillType(title: 'Phone credit', subtitle: 'Top up your mobile balance', icon: Icons.phone_iphone_rounded, color: AppColors.accentTeal),
  ];

  /// NOTE: this list is only used as placeholder/demo content (e.g. before
  /// [WalletService] has any real history). Real, persisted transactions are
  /// created by [WalletService] whenever the user transfers, withdraws or
  /// pays a bill inside the app.
  static final List<TransactionItem> transactions = [
    TransactionItem(title: 'Water Bill', group: 'Today', status: TxStatus.unsuccessful, type: TxType.debit, amount: 280, icon: Icons.water_drop_rounded, color: AppColors.accentBlue),
    TransactionItem(title: 'Income: Salary Oct', group: 'Yesterday', status: TxStatus.successful, type: TxType.credit, amount: 1200, icon: Icons.savings_rounded, color: AppColors.accentPink),
    TransactionItem(title: 'Electric Bill', group: 'Yesterday', status: TxStatus.successful, type: TxType.debit, amount: 480, icon: Icons.bolt_rounded, color: AppColors.accentIndigo),
    TransactionItem(title: 'Income: Jane transfers', group: 'Yesterday', status: TxStatus.successful, type: TxType.credit, amount: 500, icon: Icons.article_rounded, color: AppColors.accentYellow),
    TransactionItem(title: 'Internet Bill', group: 'Yesterday', status: TxStatus.successful, type: TxType.debit, amount: 100, icon: Icons.receipt_long_rounded, color: AppColors.accentTeal),
    TransactionItem(title: 'Income: Salary Oct', group: '2 days ago', status: TxStatus.successful, type: TxType.credit, amount: 1200, icon: Icons.savings_rounded, color: AppColors.accentPink),
    TransactionItem(title: 'Electric Bill', group: '2 days ago', status: TxStatus.successful, type: TxType.debit, amount: 480, icon: Icons.bolt_rounded, color: AppColors.accentIndigo),
  ];
}
