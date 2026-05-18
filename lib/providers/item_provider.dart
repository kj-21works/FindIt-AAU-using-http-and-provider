import 'package:flutter/material.dart';
import '../models/item_model.dart';
import '../services/api_service.dart';

enum ViewStatus { idle, loading, success, error }

class ItemProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  List<Item> _allItems = [];
  List<Item> _filteredItems = [];
  ViewStatus _status = ViewStatus.idle;
  String _errorMessage = '';
  bool _isSubmitting = false;

  // Filter state
  String _searchQuery = '';
  String _statusFilter = 'All'; // All | Lost | Found
  String _categoryFilter = 'All';

  // ── Getters ───────────────────────────────────────────────────────────────
  List<Item> get items => _filteredItems;
  ViewStatus get status => _status;
  String get errorMessage => _errorMessage;
  bool get isSubmitting => _isSubmitting;
  String get searchQuery => _searchQuery;
  String get statusFilter => _statusFilter;
  String get categoryFilter => _categoryFilter;
  bool get isLoading => _status == ViewStatus.loading;
  bool get hasError => _status == ViewStatus.error;

  // ── FETCH ─────────────────────────────────────────────────────────────────
  Future<void> fetchItems() async {
    _status = ViewStatus.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _allItems = await _api.fetchItems();
      _applyFilters();
      _status = ViewStatus.success;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _status = ViewStatus.error;
    } catch (_) {
      _errorMessage = 'Unexpected error. Please try again.';
      _status = ViewStatus.error;
    }
    notifyListeners();
  }

  // ── ADD ───────────────────────────────────────────────────────────────────
  Future<bool> addItem(Item item) async {
    _isSubmitting = true;
    notifyListeners();

    try {
      final created = await _api.createItem(item);
      _allItems.insert(0, created);
      _applyFilters();
      _isSubmitting = false;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _isSubmitting = false;
      notifyListeners();
      return false;
    }
  }

  // ── UPDATE ────────────────────────────────────────────────────────────────
  Future<bool> updateItem(Item item) async {
    _isSubmitting = true;
    notifyListeners();

    try {
      final updated = await _api.updateItem(item);
      final index = _allItems.indexWhere((i) => i.id == item.id);
      if (index != -1) _allItems[index] = updated;
      _applyFilters();
      _isSubmitting = false;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _isSubmitting = false;
      notifyListeners();
      return false;
    }
  }

  // ── DELETE ────────────────────────────────────────────────────────────────
  Future<bool> deleteItem(String id) async {
    try {
      await _api.deleteItem(id);
      _allItems.removeWhere((i) => i.id == id);
      _applyFilters();
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
      return false;
    }
  }

  // ── SEARCH & FILTER ───────────────────────────────────────────────────────
  void setSearchQuery(String query) {
    _searchQuery = query.toLowerCase();
    _applyFilters();
    notifyListeners();
  }

  void setStatusFilter(String filter) {
    _statusFilter = filter;
    _applyFilters();
    notifyListeners();
  }

  void setCategoryFilter(String filter) {
    _categoryFilter = filter;
    _applyFilters();
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _statusFilter = 'All';
    _categoryFilter = 'All';
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    _filteredItems = _allItems.where((item) {
      final matchesSearch = _searchQuery.isEmpty ||
          item.title.toLowerCase().contains(_searchQuery) ||
          item.category.toLowerCase().contains(_searchQuery) ||
          item.location.toLowerCase().contains(_searchQuery);

      final matchesStatus =
          _statusFilter == 'All' || item.status == _statusFilter;

      final matchesCategory =
          _categoryFilter == 'All' || item.category == _categoryFilter;

      return matchesSearch && matchesStatus && matchesCategory;
    }).toList();
  }
}
