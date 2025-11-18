import 'package:flutter/cupertino.dart';
import '../models/product.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/cart_provider.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  // Note: The onTap is usually required to navigate to the details screen
  final VoidCallback onTap;

  const ProductCard({required this.product, required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Favorites Provider: Must 'listen: true' to update the heart icon color instantly.
    final favProv = Provider.of<FavoritesProvider>(context);

    // 2. Cart Provider: Should be 'listen: false' as it only performs an action (add).
    // The main screen (home_screen or tab bar) listens for cart count changes.
    final cartProv = Provider.of<CartProvider>(context, listen: false);

    // Determine the state of the favorite button
    final isFav = favProv.isFavorite(product);

    return GestureDetector(
      // 🚀 Improvement 1: Use an InkWell or CupertinoButton instead of GestureDetector
      // if you want built-in visual feedback (tap ripple/highlight).
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8), // Added horizontal margin for better spacing
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: CupertinoColors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: CupertinoColors.black.withOpacity(0.12),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                // 🚀 Improvement 2: Ensure your path starts with 'assets/'
                // if product.image only contains the filename (e.g., item1.jpg)
                product.image,
                width:
                    80, // Slightly reduced size to give more space for text/buttons
                height: 80,
                fit: BoxFit.cover,
                // Error handling for image loading (optional but robust)
                errorBuilder: (context, error, stackTrace) => const Icon(
                    CupertinoIcons.photo,
                    size: 80,
                    color: CupertinoColors.systemGrey),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: CupertinoColors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    product.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      color: CupertinoColors.systemGrey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: CupertinoColors.black,
                        ),
                      ),
                      Row(
                        children: [
                          // FAVORITE BUTTON
                          CupertinoButton(
                            padding: EdgeInsets.zero,
                            child: Icon(
                              isFav
                                  ? CupertinoIcons.heart_fill
                                  : CupertinoIcons.heart,
                              color: isFav
                                  ? CupertinoColors.systemRed
                                  : CupertinoColors.systemGrey,
                            ),
                            // Action: Toggle the favorite state
                            onPressed: () => favProv.toggleFavorite(product),
                          ),
                          const SizedBox(
                              width: 8), // Small space between buttons
                          // ADD TO CART BUTTON
                          CupertinoButton.filled(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            borderRadius: BorderRadius.circular(8),
                            child: const Text('Add',
                                style: TextStyle(
                                    fontSize:
                                        14)), // Smaller text size for clean look
                            // Action: Add item to cart
                            onPressed: () => cartProv.add(product),
                          ),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
