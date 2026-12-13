import 'dart:convert';

import 'package:flutter/services.dart';

import '../core/constants/asset_paths.dart';
import '../models/culinary.dart';

/// Loads read-only Nusantara culinary catalog items from bundled JSON assets.
class CulinaryRepository {
  CulinaryRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  Future<List<Culinary>> loadAll() async {
    final raw = await _bundle.loadString(AssetPaths.culinariesJson);
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => Culinary.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
