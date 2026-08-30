import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/responsive.dart';
import '../../core/wallet_service.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../widgets/balance_card.dart';
import '../../widgets/menu_grid_item.dart';
import '../account/account_screen.dart';
import '../account/card_screen.dart';
import '../bills/mobile_recharge_screen.dart';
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
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const AccountScreen()));
        break;
      case 'Credit\ncard':
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const CardScreen()));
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
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const PayBillScreen()));
        break;
      case 'Mobile\nrecharge':
        Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const MobileRechargeScreen()));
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
        final device = deviceTypeOf(context);
        final horizontalPadding = responsiveValue(context, mobile: 24.0, tablet: 36.0, desktop: 48.0);
        final greetingSize = responsiveValue(context, mobile: 24.0, tablet: 27.0, desktop: 30.0);
        final gridColumns = responsiveValue(context, mobile: 3, tablet: 4, desktop: 5);
        final cardMaxWidth = responsiveValue<double?>(context, mobile: null, tablet: 460, desktop: 520);

        return Scaffold(
          backgroundColor: AppColors.scaffoldBackground,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(horizontalPadding, 20, horizontalPadding, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$_greeting,\n$firstName!',
                    style: TextStyle(
                      fontSize: greetingSize,
                      fontWeight: FontWeight.w700,
                      height: 1.25,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: cardMaxWidth ?? double.infinity),
                    child: Stack(
                      children: [
                        // Stacked-card shadow peeking out from behind the
                        // balance card, per the Home Page design.
                        Positioned(
                          left: 18,
                          right: 18,
                          bottom: -10,
                          child: Container(
                            height: 22,
                            decoration: BoxDecoration(
                              color: AppColors.accentOrange.withValues(alpha: 0.55),
                              borderRadius: const BorderRadius.vertical(
                                  bottom: Radius.circular(20)),
                            ),
                          ),
                        ),
                        BalanceCard(
                          card: MockData.primaryCard,
                          balanceOverride: wallet.balance,
                          holderNameOverride: wallet.userName,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 36),
                  GridView.count(
                    crossAxisCount: gridColumns,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: device == DeviceType.mobile ? 14 : 18,
                    crossAxisSpacing: device == DeviceType.mobile ? 14 : 18,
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
