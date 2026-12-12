import 'package:flutter/foundation.dart';
import 'package:onstore/models/Product.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Favoriler cihazda saklanır; veritabanındaki `isFavourite` varsayılandır.
class FavoritesModel extends ChangeNotifier {
  FavoritesModel() {
    _load();
  }

  static const _onKey = 'favourites_on';
  static const _offKey = 'favourites_off';

  final Set<String> _on = {};
  final Set<String> _off = {};

  String _key(Product product) => '${product.id}|${product.title}';

  bool isFavourite(Product product) {
    final key = _key(product);
    if (_on.contains(key)) return true;
    if (_off.contains(key)) return false;
    return product.isFavourite ?? false;
  }

  Future<void> toggle(Product product) async {
    final key = _key(product);
    final next = !isFavourite(product);
    (next ? _off : _on).remove(key);
    (next ? _on : _off).add(key);
    notifyListeners();
    final preferences = await SharedPreferences.getInstance();
    await preferences.setStringList(_onKey, _on.toList());
    await preferences.setStringList(_offKey, _off.toList());
  }

  Future<void> _load() async {
    final preferences = await SharedPreferences.getInstance();
    _on.addAll(preferences.getStringList(_onKey) ?? const []);
    _off.addAll(preferences.getStringList(_offKey) ?? const []);
    notifyListeners();
  }
}
