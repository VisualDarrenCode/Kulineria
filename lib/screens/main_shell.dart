import 'package:material_ui/material_ui.dart';

import '../widgets/app_bottom_nav.dart';
import 'favorites/favorites_screen.dart';
import 'home/home_screen.dart';
import 'notes/notes_screen.dart';
import 'search/search_screen.dart';

/// Main 4-tab navigation shell hosting Beranda, Cari, Favorit, and Catatan.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  void _switchTab(int index) {
    if (_currentIndex == index) return;
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(onOpenSearch: () => _switchTab(1)),
      const SearchScreen(),
      FavoritesScreen(onExploreTap: () => _switchTab(1)),
      const NotesScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: screens),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: _switchTab,
      ),
    );
  }
}
