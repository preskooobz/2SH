import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'category_screen.dart';
import 'auth_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _screens = [
    HomeScreen(),
    CategoryScreen(),
    FavoritesScreen(),
    AuthScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: _BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}

class _BottomNavigationBar extends StatelessWidget {
  const _BottomNavigationBar({
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final Function(int) onTap;

  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 400;
    final iconSize = isSmall ? 24.0 : 32.0;
    final buttonSize = isSmall ? 44.0 : 58.0;
    final fontSize = isSmall ? 11.0 : 16.0;
    final spacing = isSmall ? 2.0 : 4.0;

    final items = const [
      (Icons.home_outlined, 'Accueil'),
      (Icons.grid_view_rounded, 'Categories'),
      (Icons.favorite_border, 'Favoris'),
      (Icons.person_outline, 'Profil'),
    ];

    return Container(
      padding: EdgeInsets.fromLTRB(12, 8, 12, isSmall ? 40 : 48),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E7EA))),
      ),
      child: Row(
        children: List.generate(items.length, (index) {
          final bool active = currentIndex == index;
          final icon = items[index].$1;
          final label = items[index].$2;

          return Expanded(
            child: InkWell(
              onTap: () => onTap(index),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: buttonSize,
                    height: buttonSize,
                    decoration: BoxDecoration(
                      color: active ? const Color(0xFF3DA7EF) : Colors.transparent,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Icon(
                      icon,
                      size: iconSize,
                      color: active ? Colors.white : const Color(0xFFA2A5AD),
                    ),
                  ),
                  SizedBox(height: spacing),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: fontSize,
                      color: active ? const Color(0xFF3DA7EF) : const Color(0xFFA2A5AD),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

// Écran Favoris temporaire
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.favorite,
                size: 80,
                color: const Color(0xFFFF6B6B),
              ),
              const SizedBox(height: 16),
              const Text(
                'Mes Favoris',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1B1D22),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Vous n\'avez pas encore de favoris',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF9B9EA5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
