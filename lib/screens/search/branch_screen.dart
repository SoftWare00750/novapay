import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../widgets/app_bottom_nav.dart';
import '../shell/main_shell.dart';

class _BranchResult {
  final String name;
  final String distance;
  const _BranchResult(this.name, this.distance);
}

const _branches = [
  _BranchResult('Bank 1656 Union Street', '50 m'),
  _BranchResult('Bank Secaucus', '1,2 km'),
  _BranchResult('Bank 1657 Riverside Drive', '5,3 km'),
  _BranchResult('Bank Rutherford', '70 m'),
  _BranchResult('Bank 1656 Union Street', '30 m'),
];

/// Branch.png: a map placeholder up top, then a searchable list of nearby
/// branches below.
class BranchScreen extends StatefulWidget {
  const BranchScreen({super.key});

  @override
  State<BranchScreen> createState() => _BranchScreenState();
}

class _BranchScreenState extends State<BranchScreen> {
  final _searchController = TextEditingController(text: 'Bank');

  void _onNavTap(int index) {
    if (index == 1) return; // already on the Search stack
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => MainShell(initialIndex: index)),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      bottomNavigationBar: AppBottomNav(currentIndex: 1, onTap: _onNavTap),
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 12),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'Branch',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            // Map placeholder — swap for a real map widget/tiles.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image(
                  image: AssetImage('assets/images/branch_map.png'),
                  width: double.infinity,
                  height: 260,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(top: 16),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                decoration: const BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _searchController,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search_rounded),
                        suffixIcon: Icon(Icons.close_rounded),
                        hintText: 'Search',
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: ListView.separated(
                        itemCount: _branches.length,
                        separatorBuilder: (_, _) => const Divider(height: 22),
                        itemBuilder: (context, i) {
                          final b = _branches[i];
                          return Row(
                            children: [
                              const Icon(
                                Icons.place_rounded,
                                color: AppColors.primaryPurple,
                                size: 20,
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  b.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.5,
                                  ),
                                ),
                              ),
                              Text(
                                b.distance,
                                style: const TextStyle(
                                  color: AppColors.textMuted,
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
