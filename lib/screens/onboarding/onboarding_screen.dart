import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/image_placeholder.dart';
import '../../widgets/wave_clipper.dart';
import '../auth/sign_in_screen.dart';

class _OnboardPage {
  final String assetKey;
  final IconData icon;
  final String title;
  final String subtitle;
  const _OnboardPage(this.assetKey, this.icon, this.title, this.subtitle);
}

const _pages = [
  // Matches "Landing page.png": tilted credit-card graphic on a purple/blue
  // gradient with two frosted glass blobs behind it.
  _OnboardPage(
    'landing_card_illustration',
    Icons.credit_card_rounded,
    'Jane Cooper',
    'Ut enim ad minima veniam, quis nostrum exercitationem ullam corporis suscipit laboriosam,',
  ),
  _OnboardPage(
    'onboarding_transfer_illustration',
    Icons.bolt_rounded,
    'Instant Transfers',
    'Send money to friends and family in seconds, with zero hidden fees.',
  ),
  _OnboardPage(
    'onboarding_security_illustration',
    Icons.shield_rounded,
    'Bank-Grade Security',
    'Your data and funds are protected with end-to-end encryption.',
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  void _goNext() {
    if (_index < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOut,
      );
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const SignInScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryPurple,
      body: Stack(
        children: [
          DecoratedBox(
            decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
            child: SizedBox.expand(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (context, i) => _OnboardPageView(page: _pages[i]),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ClipPath(
              clipper: const WaveClipper(),
              child: Container(
                height: 120,
                color: Colors.white.withValues(alpha: 0.12),
              ),
            ),
          ),
          Positioned(
            left: 28,
            right: 28,
            bottom: 44,
            child: Row(
              children: [
                Row(
                  children: List.generate(_pages.length, (i) {
                    final active = i == _index;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      margin: const EdgeInsets.only(right: 6),
                      width: active ? 20 : 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: active ? 1 : 0.45),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    );
                  }),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const SignInScreen()),
                  ),
                  child: const Text(
                    'Skip',
                    style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 4),
                InkWell(
                  onTap: _goNext,
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_forward_rounded, color: AppColors.primaryPurple),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardPageView extends StatelessWidget {
  final _OnboardPage page;
  const _OnboardPageView({required this.page});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 60, 32, 200),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                // Frosted-glass blob, bleeding off the left edge (per design).
                Positioned(
                  left: -90,
                  top: 10,
                  child: _Blob(size: 190, opacity: 0.16),
                ),
                // Frosted-glass blob, lower-right (per design).
                Positioned(
                  right: -50,
                  bottom: 10,
                  child: _Blob(size: 170, opacity: 0.14),
                ),
                // Hero illustration placeholder — swap for the real PNG.
                Transform.rotate(
               angle: -0.12,
               child: Image(
               image: AssetImage('assets/images/${page.assetKey}.png'),
                width: 190,
                height: 190,
              ),
                ),
              ],
            ),
          ),
          Text(
            page.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            page.subtitle,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: 15,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

/// Soft translucent circle used behind the hero illustration.
class _Blob extends StatelessWidget {
  final double size;
  final double opacity;
  const _Blob({required this.size, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: opacity),
      ),
    );
  }
}
