import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../widgets/product_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favProv = Provider.of<FavoritesProvider>(context);

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Favorites'),
      ),
      child: SafeArea(
        child: favProv.favorites.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(CupertinoIcons.heart,
                        size: 80, color: CupertinoColors.systemGrey4),
                    SizedBox(height: 16),
                    Text(
                      'No favorites yet.',
                      style: TextStyle(
                          fontSize: 18, color: CupertinoColors.systemGrey),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: favProv.favorites.length,
                itemBuilder: (context, index) {
                  final product = favProv.favorites[index];
                  return ProductCard(
                    product: product,
                    onTap: () => Navigator.pushNamed(context, '/details',
                        arguments: product),
                  );
                },
              ),
      ),
    );
  }
}
