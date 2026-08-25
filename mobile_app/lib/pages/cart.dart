import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/cart_service.dart';
import '../services/order_service.dart';
import '../services/auth_service.dart';
import 'orders.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  bool _isPlacingOrder = false;

  @override
  Widget build(BuildContext context) {
    final cartService = Provider.of<CartService>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Your Cart 🧺',
          style: TextStyle(
            color: Color(0xFF1E1E24),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
    icon: const Icon(Icons.receipt_long_outlined, color: Color(0xFF5B5F97)),
    tooltip: 'Order History',
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const OrdersPage()),
      );
    },
  ),
  if (cartService.cart.isNotEmpty)
    IconButton(
      icon: const Icon(Icons.delete_outline, color: Color(0xFF6C757D)),
      onPressed: () => cartService.clearCart(),
    ),
],
      ),
      body: cartService.cart.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.shopping_basket_outlined,
                    size: 64,
                    color: Color(0xFF6C757D),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Your cart is empty',
                    style: TextStyle(
                      fontSize: 18,
                      color: Color(0xFF6C757D),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    itemCount: cartService.cart.length,
                    itemBuilder: (ctx, i) {
                      final item = cartService.cart[i];
                      final product = item.product;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.03),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                product.image ?? '',
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  width: 60,
                                  height: 60,
                                  color: const Color(0xFFF0F1FB),
                                  child: const Icon(Icons.grass, color: Color(0xFF5B5F97)),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.name ?? 'Product',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: Color(0xFF1E1E24),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'KSh ${product.price.toStringAsFixed(0)}',
                                    style: const TextStyle(
                                      color: Color(0xFF5B5F97),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove_circle_outline, color: Color(0xFF6C757D)),
                                  onPressed: () => cartService.decreaseQuantity(item),
                                ),
                                Text(
                                  '${item.quantity}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Color(0xFF1E1E24),
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.add_circle_outline, color: Color(0xFF5B5F97)),
                                  onPressed: () => cartService.increaseQuantity(item),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E1E24),
                            ),
                          ),
                          Text(
                            'KSh ${cartService.total.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF5B5F97),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: (cartService.cart.isEmpty || _isPlacingOrder)
                              ? null
                              : () async {
                                  final authService = Provider.of<AuthService>(context, listen: false);
                                  final ordersService = Provider.of<OrdersService>(context, listen: false);

                                  final userId = authService.user?.id;

                                  if (userId == null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Please log in first to place an order!')),
                                    );
                                    return;
                                  }

                                  setState(() {
                                    _isPlacingOrder = true;
                                  });

                                  final orderPayload = {
                                    "user_id": userId,
                                    "products": cartService.cart.map((item) => {
                                      "product_id": item.product.id,
                                      "quantity": item.quantity,
                                    }).toList(),
                                  };

                                  bool success = await ordersService.addOrder(orderPayload, authService.token);

                                  if (mounted) {
                                    setState(() {
                                      _isPlacingOrder = false;
                                    });

                                    if (success) {
                                      cartService.clearCart();
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Order placed successfully! 🎉')),
                                      );
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => const OrdersPage()),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Failed to place order. Try again.')),
                                      );
                                    }
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF5B5F97),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(26),
                            ),
                            elevation: 0,
                          ),
                          child: _isPlacingOrder
                              ? const SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5),
                                )
                              : const Text(
                                  'Checkout',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}