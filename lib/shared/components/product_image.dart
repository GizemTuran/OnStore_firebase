import 'package:flutter/material.dart';

/// Ürün görseli: `http(s)` adresleri internetten, diğer değerler
/// `assets/products/` içindeki aynı adlı dosyadan yüklenir.
/// Görsel bulunamazsa yer tutucu gösterilir.
class ProductImage extends StatelessWidget {
  const ProductImage(this.source, {Key? key}) : super(key: key);

  final String? source;

  static const assetFolder = 'assets/products/';

  @override
  Widget build(BuildContext context) {
    final value = source?.trim() ?? '';
    if (value.isEmpty) return _placeholder();

    Widget onError(BuildContext context, Object error, StackTrace? stack) {
      debugPrint('Ürün görseli yüklenemedi: $value');
      return _placeholder();
    }

    if (value.startsWith('http://') || value.startsWith('https://')) {
      return Image.network(value,
          fit: BoxFit.scaleDown, errorBuilder: onError);
    }
    return Image.asset('$assetFolder${value.split('/').last}',
        fit: BoxFit.scaleDown, errorBuilder: onError);
  }

  Widget _placeholder() => const Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Icon(Icons.image_not_supported_outlined,
              size: 40, color: Color(0xFFACACAC)),
        ),
      );
}
