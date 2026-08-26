import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/wallet_service.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../widgets/balance_card.dart';
import '../../widgets/menu_grid_item.dart';
import '../account/account_screen.dart';
import '../bills/pay_bill_screen.dart';
import '../transactions/transaction_report_screen.dart';
import '../transfer/transfer_contacts_screen.dart';
import '../withdraw/withdraw_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  void _handleAction(BuildContext context, QuickAction action) {
    switch (action.label) {
      case 'Account\nand Card':
      case 'Credit\ncard':
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const AccountScreen()));
        break;
      case 'Transfer':
        Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const TransferContactsScreen()));
        break;
      case 'Withdraw':
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const WithdrawScreen()));
        break;
      case 'Pay the\nbill':
      case 'Mobile\nrecharge':
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const PayBillScreen()));
        break;
      case 'Transaction\nreport':
        Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => const TransactionReportScreen()));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final wallet = WalletService();
    return AnimatedBuilder(
      animation: wallet,
      builder: (context, _) {
        final firstName = wallet.userName.trim().isEmpty
            ? MockData.currentUserName.split(' ').first
            : wallet.userName.split(' ').first;
        return Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          '$_greeting,\n$firstName!',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            height: 1.25,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          gradient: AppColors.buttonGradient,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(Icons.notifications_none_rounded,
                            color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  BalanceCard(
                    card: MockData.primaryCard,
                    balanceOverride: wallet.balance,
                  ),
                  const SizedBox(height: 28),
                  GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 0.95,
                    children: MockData.quickActions
                        .map((a) => MenuGridItem(
                              action: a,
                              onTap: () => _handleAction(context, a),
                            ))
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
