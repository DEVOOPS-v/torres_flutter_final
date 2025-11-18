import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/favorites_provider.dart';
import '../providers/cart_provider.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  // 1. This static method defines and shows the modal alert.
  static void _showItemAddedAlert(BuildContext context, String productName) {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) => CupertinoAlertDialog(
        title: const Text('Item Added!'),
        content: Text('$productName has been added to your cart.'),
        actions: <CupertinoDialogAction>[
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.pop(
                  context); // Dismisses the modal when "OK" is pressed
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    final favProv = Provider.of<FavoritesProvider>(context);
    final cartProv = Provider.of<CartProvider>(context, listen: false);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(product.title),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          child: Icon(
            favProv.isFavorite(product)
                ? CupertinoIcons.heart_fill
                : CupertinoIcons.heart,
            color: favProv.isFavorite(product)
                ? CupertinoColors.systemRed
                : CupertinoColors.systemGrey,
          ),
          onPressed: () => favProv.toggleFavorite(product),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  product.image,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                product.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.black,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                product.description,
                style: const TextStyle(
                  fontSize: 16,
                  color: CupertinoColors.systemGrey,
                ),
              ),
              const SizedBox(height: 20),
              CupertinoButton.filled(
                child: const Text('Add to Cart'),
                onPressed: () {
                  // 2. Call the provider method to add the item
                  cartProv.add(product);

                  // 3. Call the static alert method to show the modal
                  DetailsScreen._showItemAddedAlert(context, product.title);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
