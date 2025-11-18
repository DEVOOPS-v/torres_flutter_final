import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

// Screens
import 'screens/home_screen.dart';
import 'screens/details_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/cart_screen.dart';

// Providers
import 'providers/favorites_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/settings_provider.dart';

void main() {
  runApp(const ShowcaseApp());
}

class ShowcaseApp extends StatelessWidget {
  const ShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ],
      child: CupertinoApp(
        debugShowCheckedModeBanner: false,
        title: 'Welcome to Musica',

        // THEME CONFIGURATION: Removed Poppins font reference
        theme: const CupertinoThemeData(
          brightness: Brightness.light,
          primaryColor: CupertinoColors.systemPink,
          scaffoldBackgroundColor: CupertinoColors.systemGrey6,
          // 🛑 TEXT THEME UPDATED: Using default system font
          textTheme: CupertinoTextThemeData(
              // Removed: textStyle: TextStyle(fontFamily: 'Poppins'),
              ),
        ),

        initialRoute: '/',
        routes: {
          '/': (context) => const HomeScreen(),
          '/details': (context) => const DetailsScreen(),
          '/favorites': (context) => const FavoritesScreen(),
          '/settings': (context) => const SettingsScreen(),
          '/cart': (context) => const CartScreen(),
        },
      ),
    );
  }
}
