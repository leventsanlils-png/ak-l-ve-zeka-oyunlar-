# Firebase kurulumu (ücretsiz, yaklaşık 10 dakika)

Bu kurulumla öğrenci, öğretmen ve yönetici hesapları ve oyun sonuçları tek bir tarayıcıda değil,
ortak bir çevrimiçi veritabanında (Firebase) durur. Öğrenciler kendi telefonlarından, tabletlerinden
ya da bilgisayarlarından aynı hesapla girebilir. Ücretsiz "Spark" planı bir okul için yeterlidir;
kredi kartı istenmez.

## 1. Proje aç
1. https://console.firebase.google.com adresine Google hesabınla (leventsanli.ls@gmail.com) gir.
2. **Proje oluştur** (Create a project) → ad: `inegol-zeka` → Google Analytics'i kapatabilirsin → **Proje oluştur**.

## 2. Girişi (Authentication) aç
1. Soldaki menüden **Oluştur → Authentication** → **Başlayın**.
2. **Sign-in method** sekmesinde **E-posta/Şifre** (Email/Password) satırına tıkla, **Etkinleştir**'i aç, **Kaydet**.
   (Uygulama kullanıcı adlarını arka planda `kullaniciadi@inegol-zeka.app` biçimine çevirir; kimsenin gerçek e-posta adresi gerekmez.)

## 3. Ortak veritabanını (Firestore) aç
1. **Oluştur → Firestore Database** → **Veritabanı oluştur**.
2. Konum: `eur3 (europe-west)` → **Üretim modunda başlat** → **Etkinleştir**.
3. **Kurallar** (Rules) sekmesine geç, oradaki her şeyi sil, bu depodaki `firestore.rules` dosyasının içeriğini yapıştır → **Yayınla**.

## 4. Uygulamayı bağla
1. Proje ana sayfasında **</>** (Web) simgesine tıkla → uygulama adı: `Zeka Oyunlari` → **Uygulamayı kaydet**.
2. Ekranda çıkan `const firebaseConfig = { ... }` bilgisini kopyala.
3. Bu bilgiyi Claude'a gönder (Claude `firebase-config.js` dosyasına koyup GitHub'a yükler) ya da kendin
   GitHub'da `firebase-config.js` dosyasını açıp kalem simgesiyle düzenle: `window.FIREBASE_CONFIG = null;`
   satırını `window.FIREBASE_CONFIG = { ...kopyaladığın bilgiler... };` yap ve **Commit changes** de.
4. Authentication → **Settings → Authorized domains** listesine `leventsanlils-png.github.io` ekle.

## 5. İlk giriş
1. Uygulamayı aç → **Yönetici girişi** → kullanıcı adı `levent` ve sana verilen yönetici şifresi.
   İlk girişte yönetici hesabı Firebase'de kendiliğinden oluşur.
2. **Yönetim → Öğrenciler** bölümünden öğrencileri tek tek ya da toplu ekle. Kullanıcı adı ve şifre kendiliğinden oluşur;
   listeyi kopyalayıp öğrencilere dağıt.
3. Öğretmenler **Öğretmen girişi → Hesap oluştur** ile kendi kullanıcı adlarını ve şifrelerini belirler.

Ekranın altında "Ortak çevrimiçi veritabanına bağlı" yazıyorsa kurulum tamamdır.
