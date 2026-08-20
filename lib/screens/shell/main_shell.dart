import 'package:flutter/material.dart';
import '../../widgets/app_bottom_nav.dart';
import '../home/home_screen.dart';
import '../search/search_screen.dart';
import '../message/message_screen.dart';
import '../settings/settings_screen.dart';

/// Hosts the four persistent bottom-nav tabs (Home / Search / Message /
/// Settings) behind an IndexedStack so state is preserved when switching.
class MainShell extends StatefulWidget {
  final int initialIndex;
  const MainShell({super.key, this.initialIndex = 0});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index = widget.initialIndex;

  final _tabs = const [
    HomeScreen(),
    SearchScreen(),
    MessageScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _tabs),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}
