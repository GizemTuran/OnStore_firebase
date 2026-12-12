import 'package:flutter/foundation.dart';

/// Ürün listesindeki kategori seçimi.
class ProductFilterProvider extends ChangeNotifier {
  static const Map<String, dynamic> _tree = {
    'fashion': {
      'men': {'shirts': {}, 'pants': {}, 'shoes': {}},
      'women': {
        'shirts': {},
        'pants': {},
        'shoes': {},
        'bags': {},
        'skirts': {}
      },
      'unisex': {'accessories': {}},
    },
    'electronics': {'consoles': {}, 'tvs': {}, 'phones': {}, 'misc': {}},
  };

  List<String> _path = [];

  /// Seçili kategori yolu, örn. `['fashion', 'men', 'shoes']`.
  List<String> get filter => List.unmodifiable(_path);

  Map _node(List<String> path) {
    Map node = _tree;
    for (final name in path) {
      node = node[name] as Map;
    }
    return node;
  }

  bool get _atLeaf => _path.isNotEmpty && _node(_path).isEmpty;

  List<String> get _parent =>
      _atLeaf ? _path.sublist(0, _path.length - 1) : _path;

  /// Sekmelerde gösterilecek kategoriler. En alt düzeyde kardeşler kalır.
  List<String> get options => _node(_parent).keys.cast<String>().toList();

  String? get selected => _atLeaf ? _path.last : null;

  String get title => _parent.isEmpty ? '' : _parent.last;

  bool get isRoot => _path.isEmpty;

  /// Ekran açılırken başlangıç yolunu ayarlar (bilinmeyen adlar yok sayılır).
  /// `initState` içinden çağrıldığı için dinleyicilere haber vermez.
  void open(List<String> path) {
    _path = [];
    for (final name in path) {
      if (!_node(_path).containsKey(name)) break;
      _path.add(name);
    }
  }

  void select(String name) {
    final parent = _parent;
    if (!_node(parent).containsKey(name)) return;
    _path = [...parent, name];
    notifyListeners();
  }

  void back() {
    if (isRoot) return;
    _path = _path.sublist(0, _path.length - 1);
    notifyListeners();
  }
}
