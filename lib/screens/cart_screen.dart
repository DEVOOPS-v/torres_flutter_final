import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../models/product.dart';
import 'package:flutter/material.dart'; // Import this for ListTile compatibility (CupertinoListTile is often in a separate package or used with a Material ancestor, but we'll use a standard layout for robustness)

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  // Helper method for the empty cart state (already correctly static)
  static Widget _buildEmptyCart() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(CupertinoIcons.shopping_cart,
              size: 60, color: CupertinoColors.systemGrey),
          SizedBox(height: 16),
          Text(
            'Your cart is empty.',
            style: TextStyle(fontSize: 18, color: CupertinoColors.systemGrey),
          ),
        ],
      ),
    );
  }

  // 🛑 FIX 1: The alert method MUST be static in a StatelessWidget
  static void _showCheckoutAlert(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) => CupertinoAlertDialog(
        title: const Text('Order Placed!'),
        content: const Text(
            'Thank you for your purchase. Your cart has been cleared.'),
        actions: <CupertinoDialogAction>[
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // We listen here because the cart contents and total must update automatically
    final cartProv = Provider.of<CartProvider>(context);

    // Check if the provider properties exist before accessing them, or rely on a robust provider implementation.
    final Map<Product, int> cartItemsMap = cartProv.items;
    final List<Product> uniqueProducts = cartProv.products;
    final double totalCost = cartProv.totalCost;

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Your Cart'),
      ),
      // 🛑 FIX 2: Ensure the content is wrapped in a SafeArea to respect device notches/bars
      child: SafeArea(
        child: uniqueProducts.isEmpty
            ? _buildEmptyCart()
            : Column(
                children: [
                  // List of Cart Items (takes up remaining space)
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.only(top: 10),
                      itemCount: uniqueProducts.length,
                      itemBuilder: (context, index) {
                        final product = uniqueProducts[index];
                        final quantity = cartItemsMap[product]!;
                        final itemTotal = product.price * quantity;

                        // Using Material's ListTile equivalent (CupertinoListTile)
                        // This assumes you have access to CupertinoListTile,
                        // if not, you'd use a custom Row/Container structure.
                        return CupertinoListTile(
                          title: Text(product.title,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text(
                              'Qty: $quantity | Total: \$${itemTotal.toStringAsFixed(2)}'),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: Image.asset(
                              product.image,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Button to remove (decrease quantity)
                              CupertinoButton(
                                padding: EdgeInsets.zero,
                                onPressed: () {
                                  cartProv.remove(product);
                                },
                                child: const Icon(
                                    CupertinoIcons.minus_circle_fill,
                                    color: CupertinoColors.systemRed),
                              ),
                              // Optional: Button to add more (increase quantity)
                              /*
                              CupertinoButton(
                                padding: EdgeInsets.zero,
                                onPressed: () {
                                  cartProv.add(product); 
                                },
                                child: const Icon(CupertinoIcons.plus_circle_fill,
                                    color: CupertinoColors.systemGreen),
                              ),
                              */
                            ],
                          ),
                          onTap: () {
                            Navigator.of(context)
                                .pushNamed('/details', arguments: product);
                          },
                        );
                      },
                    ),
                  ),

                  // Checkout/Total Area (Pinned to the bottom)
                  Container(
                    decoration: const BoxDecoration(
                      color: CupertinoColors
                          .systemGroupedBackground, // Use a contrasting background
                      border: Border(
                        top: BorderSide(
                            color: CupertinoColors.systemGrey4, width: 0.5),
                      ),
                    ),
                    padding: const EdgeInsets.only(
                        left: 16.0, right: 16.0, top: 10, bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Total:',
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold)),
                            Text('\$${totalCost.toStringAsFixed(2)}',
                                style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: CupertinoColors.systemPink)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        CupertinoButton.filled(
                          onPressed: () {
                            cartProv.clear();
                            // 🛑 FIX 1: Call the static method explicitly
                            CartScreen._showCheckoutAlert(context);
                          },
                          child: const Text('Checkout'),
                        ),
                      ],
                    ),
                  )
                ],
              ),
      ), // End of SafeArea
    );
  }
}
