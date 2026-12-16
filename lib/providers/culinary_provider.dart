import 'package:flutter/foundation.dart';

import '../core/constants/strings.dart';
import '../data/culinary_repository.dart';
import '../models/culinary.dart';

enum CulinarySort { relevance, rating, name }

/// Provides catalog data, home category filtering, and combined search/filter state.
class CulinaryProvider extends ChangeNotifier {
  CulinaryProvider(this._repository);

  final CulinaryRepository _repository;

  List<Culinary> _items = [];
  bool _isLoading = false;
  String? _errorMessage;

  String _homeCategory = AppStrings.all;
  String _searchQuery = '';
  String _selectedCategory = AppStrings.all;
  String _selectedIsland = AppStrings.all;
  CulinarySort _sortBy = CulinarySort.relevance;

  List<Culinary> get allItems => List.unmodifiable(_items);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  String get homeCategory => _homeCategory;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  String get selectedIsland => _selectedIsland;
  CulinarySort get sortBy => _sortBy;

  bool get hasActiveFilters =>
      _selectedCategory != AppStrings.all || _selectedIsland != AppStrings.all;

  List<Culinary> get featuredItems =>
      _items.where((item) => item.isFeatured).toList();

  List<Culinary> get homeItems {
    if (_homeCategory == AppStrings.all) return allItems;
    return _items.where((item) => item.category == _homeCategory).toList();
  }

  List<Culinary> get searchResults {
    final results = _filterItems(
      query: _searchQuery,
      category: _selectedCategory,
      island: _selectedIsland,
    );

    switch (_sortBy) {
      case CulinarySort.relevance:
        if (_searchQuery.trim().isNotEmpty) {
          final q = _searchQuery.trim().toLowerCase();
          results.sort((a, b) {
            final aStarts = a.name.toLowerCase().startsWith(q) ? 0 : 1;
            final bStarts = b.name.toLowerCase().startsWith(q) ? 0 : 1;
            if (aStarts != bStarts) return aStarts.compareTo(bStarts);
            return b.rating.compareTo(a.rating);
          });
        }
        break;
      case CulinarySort.rating:
        results.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case CulinarySort.name:
        results.sort((a, b) => a.name.compareTo(b.name));
        break;
    }
    return results;
  }

  Culinary? findById(String id) {
    for (final item in _items) {
      if (item.id == id) return item;
    }
    return null;
  }

  Future<void> loadCatalog() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _items = await _repository.loadAll();
    } catch (_) {
      _errorMessage = AppStrings.catalogLoadError;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setHomeCategory(String category) {
    if (_homeCategory == category) return;
    _homeCategory = category;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void setSelectedIsland(String island) {
    if (_selectedIsland == island) return;
    _selectedIsland = island;
    notifyListeners();
  }

  void applyFilters({required String category, required String island}) {
    if (_selectedCategory == category && _selectedIsland == island) return;
    _selectedCategory = category;
    _selectedIsland = island;
    notifyListeners();
  }

  void resetFilters() {
    if (!hasActiveFilters) return;
    _selectedCategory = AppStrings.all;
    _selectedIsland = AppStrings.all;
    notifyListeners();
  }

  void resetSearchAndFilters() {
    if (_searchQuery.isEmpty &&
        !hasActiveFilters &&
        _sortBy == CulinarySort.relevance) {
      return;
    }
    _searchQuery = '';
    _selectedCategory = AppStrings.all;
    _selectedIsland = AppStrings.all;
    _sortBy = CulinarySort.relevance;
    notifyListeners();
  }

  void setSortBy(CulinarySort sort) {
    if (_sortBy == sort) return;
    _sortBy = sort;
    notifyListeners();
  }

  int countMatchesForFilter({
    required String category,
    required String island,
  }) {
    return _filterItems(
      query: _searchQuery,
      category: category,
      island: island,
    ).length;
  }

  List<Culinary> _filterItems({
    required String query,
    required String category,
    required String island,
  }) {
    final normalizedQuery = query.trim().toLowerCase();
    return _items.where((item) {
      final matchesCategory =
          category == AppStrings.all || item.category == category;
      final matchesIsland = island == AppStrings.all || item.island == island;
      if (!matchesCategory || !matchesIsland) return false;
      if (normalizedQuery.isEmpty) return true;
      return item.name.toLowerCase().contains(normalizedQuery) ||
          item.region.toLowerCase().contains(normalizedQuery) ||
          item.province.toLowerCase().contains(normalizedQuery) ||
          item.island.toLowerCase().contains(normalizedQuery);
    }).toList();
  }
}
