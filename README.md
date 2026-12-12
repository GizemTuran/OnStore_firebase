# OnStore

Flutter ve Firebase ile yazılmış bir alışveriş uygulaması demosu: e-posta ile giriş, kategorilere göre ürün listeleme, arama, favoriler ve sepet.

<p>
  <img src="docs/screenshots/home.png" alt="Ana sayfa" width="240">
  <img src="docs/screenshots/detail.png" alt="Ürün detayı" width="240">
  <img src="docs/screenshots/favourites.png" alt="Favoriler" width="240">
</p>

> Görsellerdeki boş ürün resimleri yer tutucudur; bkz. [Ürün görselleri](#ürün-görselleri).

## Özellikler

- E-posta/parola veya Google hesabı ile giriş (Firebase Authentication)
- Ana sayfada kısayollar, kategori kartları ve popüler ürünler
- Üç seviyeye kadar kategori gezinmesi (ör. Fashion → Men → Shirts)
- Ürün adına göre arama
- Favoriler (cihazda saklanır)
- Ürün detayı, adet seçimi ve sepet

## Kullanılan teknolojiler

| Alan | Araç |
|---|---|
| Arayüz | Flutter (Material) |
| Durum yönetimi | `provider` |
| Kimlik doğrulama | Firebase Authentication |
| Ürün kataloğu | Cloud Firestore |
| Popüler ürünler | Firebase Realtime Database |
| Yerel kayıt | `shared_preferences` |

## Kurulum

### Gereksinimler

- Flutter 3.50.3 (Dart 3.14) ile denendi
- Android SDK (API 36) ve JDK 17
- Android 7.0 (API 24) veya üzeri bir cihaz ya da emülatör

Uygulama yalnızca Android'de denendi. `ios`, `web` ve `windows` klasörleri depoda duruyor ama doğrulanmadı.

### Projeyi indirme

```bash
git clone https://github.com/caniskit/OnStore_firebase.git
cd OnStore_firebase
flutter pub get
```

Windows'ta eklentiler için Geliştirici Modu açık olmalıdır (`start ms-settings:developers`).

### Firebase

Depodaki `lib/firebase_options.dart` ve `android/app/google-services.json` mevcut bir Firebase projesine bağlıdır. Kendi projenizi kullanmak için:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Ardından Firebase konsolunda şunları yapın:

1. **Authentication** altında *Email/Password* ve *Google* yöntemlerini açın.
2. **Cloud Firestore** veritabanı oluşturup `products` koleksiyonunu doldurun.
3. **Realtime Database** oluşturup `popular_products/data` altına popüler ürünleri ekleyin.

Google ile giriş için ayrıca Android uygulamasının SHA-1 parmak izini **Project settings** altına ekleyin, sonra `google-services.json` dosyasını yeniden indirip `android/app/` içine koyun. Debug anahtarının parmak izi:

```bash
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android
```

Ürünler giriş yapmış kullanıcılar tarafından okunur, uygulamadan yazılmaz.

Firestore kuralları:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /products/{productId} {
      allow read: if request.auth != null;
      allow write: if false;
    }
  }
}
```

Realtime Database kuralları:

```json
{
  "rules": {
    "popular_products": {
      ".read": "auth != null",
      ".write": false
    }
  }
}
```

### Ürün verisi

İki veritabanında da ürünler aynı alanları kullanır:

| Alan | Tür | Açıklama |
|---|---|---|
| `title` | metin | Ürün adı |
| `description` | metin | Ürün açıklaması |
| `price` | sayı | Zorunlu |
| `rating` | sayı | Zorunlu |
| `category` | metin listesi | Genelden özele, ör. `["fashion", "men", "shirts"]` |
| `colors` | metin listesi | ARGB değerleri, ör. `"0xFFF6625E"` |
| `images` | metin listesi | Dosya adı veya `https://` adresi |
| `isFavourite` | mantıksal | Favori durumunun başlangıç değeri |
| `isPopular` | mantıksal | Popüler ürün işareti |

Firestore'da ürünün kimliği belge kimliğidir. Realtime Database'de ayrıca bir `id` alanı gerekir.

Tanınan kategoriler:

- `fashion`
  - `men`: `shirts`, `pants`, `shoes`
  - `women`: `shirts`, `pants`, `shoes`, `bags`, `skirts`
  - `unisex`: `accessories`
- `electronics`: `consoles`, `tvs`, `phones`, `misc`

Kategori listesi [`lib/models/ProductFilter.dart`](lib/models/ProductFilter.dart) dosyasında tanımlıdır.

### Ürün görselleri

`images` alanı `https://` ile başlıyorsa görsel internetten yüklenir. Aksi halde aynı adlı dosya `assets/products/` klasöründe aranır. Depoda ürün görseli bulunmadığı için, dosyaları ekleyene kadar yer tutucu görünür.

## Çalıştırma

```bash
flutter run
```

APK üretmek için:

```bash
flutter build apk --debug
```

Release derlemesi şu an debug anahtarıyla imzalanıyor; yayınlamadan önce [`android/app/build.gradle.kts`](android/app/build.gradle.kts) içine kendi imza ayarınızı ekleyin.

## Testler

```bash
flutter test
flutter analyze
```

`flutter analyze` hata vermez, ancak eski koddan kalan uyarılar listeler.

## Proje yapısı

```
lib/
  core/services/   Firebase Authentication ve veri erişimi
  models/          Ürün, sepet, favori ve kategori modelleri
  pages/           Ekranlar (her ekranın kendi components/ klasörü var)
  shared/          Ortak bileşenler
  routes.dart      Sayfa rotaları
  theme.dart       Tema
assets/            İkonlar, resimler, yazı tipleri, ürün görselleri
test/              Widget ve model testleri
```

## Bilinen eksikler

- **Checkout**, kupon kodu ve şifre sıfırlama henüz işlevsiz.
- **Daily Gift** yalnızca "coming soon" mesajı gösterir.
- Sepet bellekte tutulur: uygulama kapanınca silinir, çıkış yapınca temizlenmez.
- Seçilen renk sepete aktarılmaz.
- Favoriler hesaba değil cihaza kaydedilir.

## Sorun giderme

- **Ürünler yüklenmiyor:** Giriş yapıldığını ve yukarıdaki güvenlik kurallarının yayınlandığını kontrol edin.
- **Android derlemesi SDK bulamıyor:** `ANDROID_HOME` ve `ANDROID_SDK_ROOT` değişkenleri SDK'nın kök klasörünü göstermelidir (`cmdline-tools` altını değil).
- **Kotlin "different roots" hatası (Windows):** Proje ile pub önbelleği farklı sürücülerdeyse oluşur; `android/gradle.properties` içindeki `kotlin.incremental=false` bunun içindir.
