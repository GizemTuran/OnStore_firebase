import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Firebase yapılandırması (proje: onstore-e1671).
///
/// Şu an yalnızca Android tanımlı. iOS / web / Windows için
/// `dart pub global activate flutterfire_cli && flutterfire configure`
/// komutunu çalıştırıp bu dosyayı yeniden üretin.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('Web için flutterfire configure çalıştırın.');
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
            '${defaultTargetPlatform.name} için flutterfire configure çalıştırın.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyA47t9Y4oDf_J2HY4ZPkQXV1qDV2QQDqvY',
    appId: '1:1020281584005:android:8f542b453ca5b0ea48ecec',
    messagingSenderId: '1020281584005',
    projectId: 'onstore-e1671',
    databaseURL: 'https://onstore-e1671-default-rtdb.europe-west1.firebasedatabase.app',
    storageBucket: 'onstore-e1671.appspot.com',
  );
}
