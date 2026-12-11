# VELORA — Mini Katalog Uygulaması

[English](README.md) | [Türkçe](README_TR.md)

**Quiet luxury tasarım anlayışından esinlenen Flutter tabanlı moda kataloğu ve alışveriş sepeti simülasyonu.**

VELORA, Flutter Mini Katalog Uygulaması ödevi kapsamında geliştirilmiş eğitim amaçlı bir mobil uygulamadır. Altı üründen oluşan bir moda koleksiyonu sunar; ürün keşfi, varyant seçimi, alışveriş sepeti ve sipariş onayı işlemlerini gerçek ödeme veya backend bağlantısı olmadan simüle eder.

## Özellikler

- Yerel JSON dosyasından okunan, iki sütunlu ürün kataloğu.
- Kategori filtreleme ve büyük/küçük harften bağımsız ürün adı araması.
- Görsel, açıklama, fiyat, beden, renk ve stok bilgilerini içeren ürün detay ekranı.
- Varyant bazlı sepet kalemleri, adet yönetimi, stok kontrolü, ürün silme ve ara toplam hesaplama.
- Onaylama ve iptal seçenekli sipariş simülasyonu.
- Türk lirası fiyat biçimlendirmesi, özel tipografi, kampanya görselleri ve native uygulama ikonları.
- Kurulum sonrasında çevrimdışı kullanım; harici API gerektirmez.

## Ekran görüntüleri

| Ana sayfa | Ürün detayı |
| :---: | :---: |
| <img src="docs/screenshots/01_home_screen.webp" width="260" alt="Ana sayfa"> | <img src="docs/screenshots/02_product_detail.webp" width="260" alt="Ürün detayı"> |
| **Ürün seçenekleri** | **Alışveriş sepeti** |
| <img src="docs/screenshots/03_product_options.webp" width="260" alt="Ürün seçenekleri"> | <img src="docs/screenshots/04_shopping_bag.webp" width="260" alt="Alışveriş sepeti"> |

## Geliştirme ortamı

| Bileşen | Sürüm / araç |
| --- | --- |
| Flutter SDK | 3.50.1 (stable) |
| Dart SDK | 3.14.0 |
| Kod editörü | Visual Studio Code |
| Android araçları | Android Studio, Android SDK ve emülatör |
| Geliştirme bilgisayarı | macOS, Apple Silicon |
| Test edilen cihaz | Pixel 9 Android emülatörü |
| Proje platformları | Android ve iOS (iOS çalışma testi yapılmadı) |

Proje, kullanılan Flutter şablonundaki Material widget yapısını (`material_ui`) kullanır. State yönetimi, ağ erişimi veya tipografi için ek uygulama paketi eklenmemiştir. İsteğe bağlı native ikon üretim scripti Python ve Pillow kullanır; bunlar Flutter uygulamasını çalıştırmak için gerekli değildir.

## Kurulum ve çalıştırma

Flutter SDK'yı kurun ve Android Studio ile bir Android emülatörü yapılandırın. iOS geliştirme için macOS ve Xcode gereklidir.

GitHub üzerindeki **Code** menüsünden repository adresini alarak projeyi klonlayın ve terminalde proje klasörünü açın.

```bash
flutter --version
flutter doctor
flutter pub get
flutter devices
flutter run
```

Belirli bir cihazı seçmek için `flutter run -d DEVICE_ID` komutunu kullanın. `DEVICE_ID` yerine `flutter devices` çıktısındaki cihaz kimliğini yazın.

### Android release derlemesi

```bash
flutter build apk --release
```

Çıktı: `build/app/outputs/flutter-apk/app-release.apk`

Bu çıktı yerel release derlemesidir; Google Play mağazasında yayınlandığı anlamına gelmez.

## Proje mimarisi

```text
lib/
├── core/       # Tasarım sabitleri, tema ve fiyat biçimlendirme
├── models/     # Ürün ve sepet kalemi modelleri
├── services/   # Yerel JSON verisinin okunması
├── screens/    # Katalog, ürün detayı ve sepet
├── widgets/    # Yeniden kullanılabilir arayüz bileşenleri
└── main.dart   # Uygulama giriş noktası
assets/
├── data/       # products.json
├── fonts/      # Cormorant Garamond ve lisansı
├── icons/      # Uygulama ikonu kaynakları
└── images/     # Ürün ve kampanya görselleri
scripts/        # Native ikon üretimi
test/           # Otomatik testler
```

`ProductService`, paketlenen JSON verisini `rootBundle` ile okuyarak `fromJson` üzerinden `Product` nesnelerine dönüştürür. Model `toJson` metodunu da içerir. Ana sayfada `GridView.builder` ile ürün kartları, sepette ise liste tabanlı düzen kullanılır. Named Routes ve Route Arguments ile ürün nesnesi detay ekranına aktarılır. `CartState`, `ChangeNotifier` kullanır ve `CartScope` (`InheritedNotifier`) üzerinden ekranlar arasında paylaşılır. Renk ve beden farklı sepet kalemlerini oluştururken stok kontrolü ürün düzeyinde yapılır.

## Proje yönergesine uygunluk

Uygulama; StatelessWidget ve StatefulWidget, temel Dart koleksiyonları ve null safety, navigasyon ve Route Arguments, JSON serileştirme, dinamik liste ve GridView, asset yönetimi, arama/filtreleme ve state güncelleme gibi eğitim hedeflerini uygular. Yönergede verilen örnek API yerine çevrimdışı çalışmayı destekleyen yerel demo JSON verisi ve özel görseller kullanılmıştır; canlı API entegrasyonu yapılmamıştır.

## Testler ve kalite kontrolü

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

12 Aralık 2026 tarihinde doğrulanan sonuçlar:

| Kontrol | Sonuç |
| --- | --- |
| Dart biçimlendirme | 22 dosya, değişiklik yok |
| Statik analiz | Sorun bulunmadı |
| Otomatik testler | 11 başarılı |
| Android release APK | Başarıyla oluşturuldu, 49,4 MB |
| Android uygulama adı ve ikonu | Görsel olarak doğrulandı |

Otomatik testler ürün verisi yükleme, widget davranışları ve sepet iş mantığını kapsar. Ekran görüntüleri Android üzerindeki temel kullanım akışlarını gösterir; kapsamlı manuel test kaydı yerine geçmez. iOS çalışma testi ve release modunda işlevsel test ayrıca doğrulanmamıştır.

## Tasarım ve görsel kaynaklar

Görsel kimlik, fildişi, kum ve antrasit tonlarını Cormorant Garamond başlıklarla birleştirir. Ürün ve kampanya görselleri eğitim amaçlı demo için yapay zekâ ile üretilmiştir. Yazı tipi lisansı `assets/fonts/OFL.txt` dosyasında yer alır. Katalog ürünleri ve fiyatları örnek niteliğindedir.

## Kapsam ve sınırlamalar

- Backend, kullanıcı girişi, gerçek ödeme ve kalıcı sipariş kaydı bulunmaz.
- Sepet bilgileri bellekte tutulur ve uygulama yeniden başlatıldığında sıfırlanır.
- Seçilen renge göre ürün fotoğrafı değişmez; stok varyant değil ürün bazında tutulur.
- Demo fiyatlandırmada kayan noktalı sayılar kullanılır; gerçek finansal sistemlerde tam sayı kuruş veya kesin ondalık aritmetik tercih edilmelidir.

## Geliştirici

Rümeysa Kocabaş — Bilgisayar Mühendisliği

Eğitim amaçlı Flutter mini katalog projesi, Aralık 2026.
