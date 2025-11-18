import 'package:flutter/cupertino.dart';

class BottomNav extends CupertinoTabBar {
  BottomNav({
    required int currentIndex,
    required ValueChanged<int> onTap,
    Key? key,
  }) : super(
          key: key,
          currentIndex: currentIndex,
          onTap: onTap,
          activeColor: CupertinoColors.systemPink,
          items: const [
            // Index 0
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.home),
              label: 'Home',
            ),
            // Index 1
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.heart),
              label: 'Favs',
            ),
            // ✅ Index 2: CART (Appears before Settings)
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.shopping_cart),
              label: 'Cart',
            ),
            // ✅ Index 3: SETTINGS (Appears after Cart)
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.settings),
              label: 'Settings',
            ),
          ],
        );
}
