# İnegöl Akıl ve Zekâ Oyunları

Yönetici: **Levent ŞANLI**

Telefon, tablet ve akıllı tahtada (dokunmatik, yatay ve dikey) tam ekran çalışan akıl ve zekâ oyunları uygulaması.

- **İlkokul:** Equilibrio, Q-bitz, Pentago, Küre, Abluka, Motif
- **Ortaokul:** Mangala, Abluka, Küre, Pentago, Kulami
- **Ekstra:** Reversi, Sumo, 3 Taş, Renkli Bardaklar, Hanoi Kulesi, Hedef 4, Koridor, Kendoku, Hafıza Kartları

## Girişler

- **Yönetici girişi:** kullanıcı adı `levent`. Öğrenci hesaplarını oluşturur (kullanıcı adı ve şifre kendiliğinden üretilir), öğretmen ve öğrenci hesaplarını açar, kapatır, siler; bütün sonuçları görür.
- **Öğretmen girişi:** öğretmenler “Hesap oluştur” ile kendi kullanıcı adlarını ve şifrelerini belirler; öğrenci sonuçlarını görür.
- **Öğrenci girişi:** öğrenci, yöneticinin verdiği kullanıcı adı ve şifreyle kendi telefonundan, tabletinden ya da bilgisayarından girer. Oynadığı oyunların sonuçları kaydedilir.

Hesapların ve sonuçların her cihazda ortak olması için Firebase kurulumu gerekir: bkz. `FIREBASE-KURULUM.md`. Kurulum yapılana kadar uygulama yerel modda çalışır (hesaplar yalnızca o cihazda).

## Kullanım

- **Web:** Depoda GitHub Pages açıldığında uygulama şu adreste çalışır:
  `https://leventsanlils-png.github.io/ak-l-ve-zeka-oyunlar-/`
  Telefonda ya da tablette bu adresi açıp tarayıcı menüsünden **Ana ekrana ekle** dersen uygulama gibi tam ekran ve internetsiz çalışır. Akıllı tahtada tarayıcıda açıp sağ üstteki tam ekran düğmesine basman yeterli.
- **Android:** `Inegol-Zeka-Oyunlari.apk` dosyasını telefona ya da tablete indirip dokun. "Bilinmeyen kaynaklardan yüklemeye izin ver" sorulursa izin ver. Uygulama "Zekâ Oyunları" adıyla kurulur ve internetsiz çalışır (Android 5.0 ve üzeri).

## Güncelleme

`index.html` uygulamanın tamamıdır. Yeni sürümde bu dosyayı değiştirmek web sürümünü günceller. APK'yı yenilemek için `android/build-apk.sh` betiği kullanılır; `android/AndroidManifest.xml` içindeki `versionCode` bir artırılmalı ve aynı imza anahtarı (zeka.jks) kullanılmalıdır.
