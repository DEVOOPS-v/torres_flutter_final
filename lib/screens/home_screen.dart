import 'package:flutter/cupertino.dart';
import '../widgets/product_card.dart';
import '../widgets/bottom_nav.dart';
import '../data/sample_data.dart';
import 'favorites_screen.dart';
import 'settings_screen.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBar: BottomNav(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
      ),
      tabBuilder: (context, index) {
        switch (index) {
          case 0:
            // Index 0: Home Screen (Product List)
            return CupertinoPageScaffold(
              navigationBar: const CupertinoNavigationBar(
                middle: Text('Showcase App'),
              ),
              child: SafeArea(
                child: ListView(
                  padding: const EdgeInsets.all(12),
                  children: sampleProducts.map((product) {
                    return ProductCard(
                      product: product,
                      onTap: () => Navigator.pushNamed(
                        context,
                        '/details',
                        arguments: product,
                      ),
                    );
                  }).toList(),
                ),
              ),
            );

          case 1:
            // Index 1: Favorites Screen
            return const FavoritesScreen();

          case 2:
            // ✅ FIX: Index 2 MUST now return the CartScreen
            return const CartScreen();

          case 3:
            // ✅ FIX: Index 3 MUST now return the SettingsScreen
            return const SettingsScreen();

          default:
            return const Center(child: Text('Unknown Page'));
        }
      },
    );
  }
}
