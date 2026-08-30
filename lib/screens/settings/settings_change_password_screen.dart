import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/primary_button.dart';

/// Setting #2: change password from within Settings (Recent / New /
/// Confirm password), distinct from the Forgot-password reset flow.
class SettingsChangePasswordScreen extends StatefulWidget {
  const SettingsChangePasswordScreen({super.key});

  @override
  State<SettingsChangePasswordScreen> createState() =>
      _SettingsChangePasswordScreenState();
}

class _SettingsChangePasswordScreenState
    extends State<SettingsChangePasswordScreen> {
  final _recentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _submitting = false;

  bool get _formValid =>
      _recentController.text.trim().isNotEmpty &&
      _newController.text.trim().isNotEmpty &&
      _confirmController.text.trim() == _newController.text.trim();

  @override
  void initState() {
    super.initState();
    _recentController.addListener(_onChanged);
    _newController.addListener(_onChanged);
    _confirmController.addListener(_onChanged);
  }

  void _onChanged() => setState(() {});

  Future<void> _submit() async {
    setState(() => _submitting = true);
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    setState(() => _submitting = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Password changed successfully')),
    );
    Navigator.of(context).maybePop();
  }

  @override
  void dispose() {
    _recentController.removeListener(_onChanged);
    _newController.removeListener(_onChanged);
    _confirmController.removeListener(_onChanged);
    _recentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(8, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
                  ),
                  const SizedBox(width: 4),
                  const Text('Change password',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
                ],
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceWhite,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.textPrimary.withValues(alpha: 0.06),
                        blurRadius: 24,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Recent password',
                          style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textMuted)),
                      const SizedBox(height: 10),
                      AppTextField(
                        controller: _recentController,
                        hint: 'Recent password',
                        obscureText: true,
                      ),
                      const SizedBox(height: 18),
                      const Text('New password',
                          style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textMuted)),
                      const SizedBox(height: 10),
                      AppTextField(
                        controller: _newController,
                        hint: 'New password',
                        obscureText: true,
                      ),
                      const SizedBox(height: 18),
                      const Text('Confirm password',
                          style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textMuted)),
                      const SizedBox(height: 10),
                      AppTextField(
                        controller: _confirmController,
                        hint: 'Confirm new password',
                        obscureText: true,
                      ),
                      const SizedBox(height: 24),
                      PrimaryButton(
                        label: 'Change password',
                        isLoading: _submitting,
                        onPressed: _formValid ? _submit : null,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
