import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/responsive.dart';
import '../../data/mock_data.dart';
import '../../widgets/balance_card.dart';
import '../../widgets/common.dart';
import '../../widgets/primary_button.dart';

/// Card.png: a "Card" pill/tab, then each of the user's cards full-size
/// (second card shows an active/frozen toggle), then "Add card".
class CardScreen extends StatefulWidget {
  const CardScreen({super.key});

  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen> {
  bool _secondCardActive = true;

  @override
  Widget build(BuildContext context) {
    final cards = MockData.cards;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const ScreenHeader(title: 'Card'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: ResponsiveCenter(
          maxWidth: 480,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  gradient: AppColors.buttonGradient,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('Card',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
              ),
              const SizedBox(height: 20),
              for (var i = 0; i < cards.length; i++) ...[
                if (i == 0)
                  BalanceCard(card: cards[i])
                else
                  Stack(
                    children: [
                      BalanceCard(card: cards[i]),
                      Positioned(
                        right: 16,
                        bottom: 16,
                        child: Switch(
                          value: _secondCardActive,
                          activeThumbColor: Colors.white,
                          activeTrackColor: Colors.white38,
                          onChanged: (v) => setState(() => _secondCardActive = v),
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 18),
              ],
              const SizedBox(height: 8),
              PrimaryButton(label: 'Add card', onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
