import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../widgets/common.dart';
import '../../widgets/image_placeholder.dart';
import 'transfer_amount_screen.dart';

class TransferContactsScreen extends StatefulWidget {
  const TransferContactsScreen({super.key});

  @override
  State<TransferContactsScreen> createState() => _TransferContactsScreenState();
}

class _TransferContactsScreenState extends State<TransferContactsScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final results = MockData.contacts
        .where((c) => c.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const ScreenHeader(title: 'Transfer money to'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 4, 24, 12),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                hintText: 'Write name, phone or card number',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              itemCount: results.length,
              separatorBuilder: (_, _) => const Divider(height: 28),
              itemBuilder: (context, i) {
                final contact = results[i];
                return _ContactRow(
                  contact: contact,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => TransferAmountScreen(contact: contact),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final Contact contact;
  final VoidCallback onTap;
  const _ContactRow({required this.contact, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundImage: AssetImage(
                'assets/images/contact_${contact.name.split(' ').first.toLowerCase()}.png',
  ),
),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              contact.name,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
        ],
      ),
    );
  }
}
