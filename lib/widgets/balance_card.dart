import 'package:flutter/material.dart';
import '../core/wallet_service.dart';
import '../models/models.dart';

/// The dark gradient "wallet" card with a soft teal blob accent, matching
/// the Home Page / Account screens.
///
/// This always represents the signed-in user's *real* wallet: the holder
/// name is their real name, while the card number/expiry are a generic,
/// fixed placeholder (there's no real card issuer behind this test wallet).
/// Both are masked by default; tapping the eye icon reveals them.
class BalanceCard extends StatefulWidget {
  final BankCard card;

  /// When provided, this live balance (e.g. from [WalletService]) is shown
  /// instead of [card.balance] — used for the user's real, spendable wallet.
  final double? balanceOverride;

  /// When provided, shown instead of [card.holderName] — used to show the
  /// real signed-in user's name on their wallet card.
  final String? holderNameOverride;

  const BalanceCard({
    super.key,
    required this.card,
    this.balanceOverride,
    this.holderNameOverride,
  });

  @override
  State<BalanceCard> createState() => _BalanceCardState();
}

class _BalanceCardState extends State<BalanceCard> {
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    final card = widget.card;
    final holderName = widget.holderNameOverride?.trim().isNotEmpty == true
        ? widget.holderNameOverride!
        : card.holderName;

    return AspectRatio(
      aspectRatio: 1.6,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [card.start, card.end],
                ),
              ),
            ),
            Positioned(
              top: -30,
              right: -10,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: card.blobColor.withValues(alpha: 0.55),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 18, 16, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          holderName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () async {
                          await WalletService().toggleCurrency();
                          if (mounted) setState(() {});
                        },
                        child: Text(
                          WalletService().currencySymbol == '₦' ? '₦ NGN' : r'$ USD',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      _RevealButton(
                        revealed: _revealed,
                        onTap: () => setState(() => _revealed = !_revealed),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    card.tier,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    _revealed ? kGenericCardNumber : card.maskedNumber,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Text(
                          WalletService.formatAmount(
                              widget.balanceOverride ?? card.balance),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          if (_revealed) ...[
                            Text(
                              'VALID THRU $kGenericCardExpiry',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.8),
                                fontSize: 10.5,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.4,
                              ),
                            ),
                            const SizedBox(height: 3),
                          ],
                          Text(
                            card.network,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              fontStyle: FontStyle.italic,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RevealButton extends StatelessWidget {
  final bool revealed;
  final VoidCallback onTap;
  const _RevealButton({required this.revealed, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.16),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(7),
          child: Icon(
            revealed ? Icons.visibility_off_rounded : Icons.visibility_rounded,
            color: Colors.white,
            size: 17,
          ),
        ),
      ),
    );
  }
}