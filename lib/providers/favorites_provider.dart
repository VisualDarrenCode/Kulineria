import 'package:flutter/foundation.dart';

import '../core/constants/strings.dart';
import '../data/local_storage_service.dart';
import '../models/culinary.dart';
import '../models/favorite.dart';

/// Manages locally persisted favorite culinary items.
class FavoritesProvider extends ChangeNotifier {
  FavoritesProvider(this._storage);

  final LocalStorageService _storage;
  List<Favorite> _favorites = [];

  List<Favorite> get favorites => List.unmodifiable(_favorites);
  int get count => _favorites.length;

  Future<void> init() async {
    _favorites = await _storage.loadFavorites();
    _favorites.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    notifyListeners();
  }

  bool isFavorite(String culinaryId) {
    return _favorites.any((fav) => fav.culinaryId == culinaryId);
  }

  /// Toggles favorite status and returns `true` when added, `false` when removed.
  Future<bool> toggleFavorite(String culinaryId) async {
    final index = _favorites.indexWhere((fav) => fav.culinaryId == culinaryId);
    final bool added;
    if (index >= 0) {
      _favorites.removeAt(index);
      added = false;
    } else {
      _favorites.insert(
        0,
        Favorite(culinaryId: culinaryId, createdAt: DateTime.now()),
      );
      added = true;
    }
    notifyListeners();
    await _storage.saveFavorites(_favorites);
    return added;
  }

  List<Culinary> resolveCulinaries(
    List<Culinary> catalog, {
    String category = AppStrings.all,
    bool newestFirst = true,
  }) {
    final byId = {for (final item in catalog) item.id: item};
    final sorted = List<Favorite>.from(_favorites)
      ..sort(
        (a, b) => newestFirst
            ? b.createdAt.compareTo(a.createdAt)
            : a.createdAt.compareTo(b.createdAt),
      );

    final result = <Culinary>[];
    for (final fav in sorted) {
      final dish = byId[fav.culinaryId];
      if (dish == null) continue;
      if (category != AppStrings.all && dish.category != category) continue;
      result.add(dish);
    }
    return result;
  }

  int countForCategory(List<Culinary> catalog, String category) {
    if (category == AppStrings.all) {
      return resolveCulinaries(catalog).length;
    }
    return resolveCulinaries(catalog, category: category).length;
  }

  void clear() {
    _favorites = [];
    notifyListeners();
  }
}
