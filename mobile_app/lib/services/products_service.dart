import 'package:flutter/material.dart';
import '../models/products_model.dart';
import 'api_service.dart';

class ProductsService extends ChangeNotifier{
  final ApiService apiService = ApiService();

  List<ProductsModel> products = [];
  List<CategoryModel> categories = [];

  bool isLoading = false;

  Future<void> fetchProducts() async {
    isLoading = true;
    notifyListeners();

    try{
      final response = await apiService.get("/fetchAllProducts");

      products = (response as List)
          .map((product) => ProductsModel.fromJson(product))
          .toList();

    }catch(e){
      print("Error fetching products: $e");
    }finally{
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchCategories() async {
    isLoading = true;
    notifyListeners();

    try{
      final response = await apiService.get("/fetchAllCategories");

      categories = (response as List)
          .map((category) => CategoryModel.fromJson(category))
          .toList();

    }catch(e){
      print("Error fetching categories: $e");
    }finally{
      isLoading = false;
      notifyListeners();
    }
  }


  Future<void> fetchProductsByCategory(int id) async {
    isLoading = true;
    notifyListeners();

    try{
      final response = await apiService.get("/fetchProductsByCategory/$id");

      products = (response as List)
          .map((product) => ProductsModel.fromJson(product))
          .toList();

    }catch(e){
      print("Error fetching products: $e");
    }finally{
      isLoading = false;
      notifyListeners();
    }
  }
}