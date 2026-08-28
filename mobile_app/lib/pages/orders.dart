import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/order_service.dart';
import '../services/auth_service.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadOrders();
    });
  }

  void _loadOrders() {
    final authService = Provider.of<AuthService>(context, listen: false);
    final ordersService = Provider.of<OrdersService>(context, listen: false);

    if (authService.user?.id != null) {
      ordersService.fetchOrders(authService.user!.id, authService.token);
    }
  }

  Map<String, List<OrdersModel>> _groupOrdersByDate(List<OrdersModel> orders) {
    Map<String, List<OrdersModel>> grouped = {};
    for (var order in orders) {
      String dateKey =
          "${order.createdAt.year}-${order.createdAt.month.toString().padLeft(2, '0')}-${order.createdAt.day.toString().padLeft(2, '0')}";
      if (!grouped.containsKey(dateKey)) {
        grouped[dateKey] = [];
      }
      grouped[dateKey]!.add(order);
    }
    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    final ordersService = Provider.of<OrdersService>(context);
    final groupedOrders = _groupOrdersByDate(ordersService.orders);
    final dates = groupedOrders.keys.toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF1E1E24)),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            'Your Orders 📦',
            style: TextStyle(color: Color(0xFF1E1E24), fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
      body: ordersService.isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF5B5F97)))
          : ordersService.orders.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.inventory_2_outlined, size: 64, color: Color(0xFF6C757D)),
                      const SizedBox(height: 16),
                      const Text(
                        'No orders placed yet',
                        style: TextStyle(fontSize: 18, color: Color(0xFF6C757D), fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _loadOrders,
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5B5F97)),
                        child: const Text('Refresh Orders', style: TextStyle(color: Colors.white)),
                      )
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () async => _loadOrders(),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: dates.length,
                    itemBuilder: (ctx, index) {
                      final date = dates[index];
                      final items = groupedOrders[date]!;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(top: 8, bottom: 12),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFF5B5F97).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '📅 Placed on: $date',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: Color(0xFF5B5F97),
                              ),
                            ),
                          ),
                          ...items.map((order) => Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.all(16),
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
                                        order.image,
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
                                            order.productName.isEmpty
                                                ? 'Product #${order.productId}'
                                                : order.productName,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                              color: Color(0xFF1E1E24),
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            'Qty: ${order.quantity} | KSh ${order.price.toStringAsFixed(0)}',
                                            style: const TextStyle(color: Color(0xFF6C757D)),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF0F1FB),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        (order.orderStatus == '0' || order.orderStatus == 'completed')
                                            ? 'Completed'
                                            : 'Pending',
                                        style: const TextStyle(
                                          color: Color(0xFF5B5F97),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )),
                        ],
                      );
                    },
                  ),
                ),
    );
  }
}