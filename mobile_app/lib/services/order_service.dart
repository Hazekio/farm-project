import 'package:flutter/material.dart';
import "../services/api_service.dart";
import "../services/auth_service.dart";

class OrdersService extends ChangeNotifier {
  final ApiService apiService = ApiService();
  final AuthService authService = AuthService();

  List<OrdersModel> orders = [];
  bool isLoading = false;

  Future<void> fetchOrders(int userId, String? token) async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await apiService.get("/fetchOrdersByUser/$userId", token: token);

      orders = (response as List)
          .map((order) => OrdersModel.fromJson(order))
          .toList();
    } catch (e) {
      print("Error fetching orders: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // New order
  Future<bool> addOrder(Map<String, dynamic> data, String? token) async {
    isLoading = true;
    notifyListeners();

    try {
      await apiService.post("/saveNewOrder", data, token: token);
      return true;
    } catch (e) {
      print("Error creating new order: $e");
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}

// Model
class OrdersModel {
  final int id;
  final int productId;
  final String productName;
  final int quantity;
  final String orderStatus;
  final double price;
  final String image;
  final DateTime createdAt;

  OrdersModel({
    required this.productId,
    required this.quantity,
    required this.id,
    required this.productName,
    required this.price,
    required this.image,
    this.orderStatus = "",
    required this.createdAt,
  });

  factory OrdersModel.fromJson(Map<String, dynamic> json) {
    final product = json["product"];
    String rawImage = product != null ? (product["image"] ?? "") : "";
    
    // Clean path to extract filename (e.g. "tomato.jpg")
    String fileName = rawImage.split('/').last;

    // Build backend storage URL
    String imageUrl = fileName.isNotEmpty
        ? "http://127.0.0.1:8000/api/image/products/$fileName"
        : "";

    DateTime parsedDate;
    try {
      parsedDate = json['created_at'] != null 
          ? DateTime.parse(json['created_at'].toString()) 
          : DateTime.now();
    } catch (_) {
      parsedDate = DateTime.now();
    }

    return OrdersModel(
      productId: json['product_id'] ?? 0,
      quantity: json['quantity'] ?? 0,
      orderStatus: json['order_status'] == 0 ? 'Fulfilled' : 'Being Processed',
      id: json["id"] ?? 0,
      productName: product != null ? (product["name"] ?? "") : "",
      price: product != null ? (product["price"] as num).toDouble() : 0.0,
      image: imageUrl,
      createdAt: parsedDate,
    );
  }
}