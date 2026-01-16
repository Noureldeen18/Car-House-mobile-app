import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../services/supabase_service.dart';
import '../models/schema_models.dart' as schema;

class AppDataProvider extends ChangeNotifier {
  final SupabaseService _service = SupabaseService();

  List<schema.Category> _categories = [];
  List<schema.Product> _products = [];
  bool _isLoading = false;
  String? _error;

  List<schema.Category> get categories => _categories;
  List<schema.Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get error => _error;

  AppDataProvider() {
    loadData();
  }

  Future<void> loadData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Parallel fetch with proper typing
      final List<schema.Category> fetchedCategories = await _service.getCategories();
      final List<schema.Product> fetchedProducts = await _service.getProducts();

      _categories = fetchedCategories;
      _products = fetchedProducts;
    } catch (e) {
      _error = e.toString();
      debugPrint('Error loading data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<schema.Product> getProductsByCategory(String categoryId) {
    return _products.where((p) => p.categoryId == categoryId).toList();
  }
}
