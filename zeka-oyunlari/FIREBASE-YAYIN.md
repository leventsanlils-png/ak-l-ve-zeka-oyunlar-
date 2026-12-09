# Uygulamayı Firebase Hosting'e yükleme

Uygulama Firebase'e zaten bağlı: girişler (Yönetici, Öğretmen, Öğrenci) ve oyun sonuçları
`inegol-zeka-oyunlari` projesindeki Firestore veritabanında tutuluyor. Bu adımlar uygulamanın
kendisini de Firebase'in sunucusundan yayınlar. Adres şu olur:

**https://inegol-zeka-oyunlari.web.app**

Yükleme için Google hesabınla giriş yapman gerektiğinden bu adımları kendi bilgisayarında bir kez yaparsın.

## 1. Gerekenleri kur (bir kez)
1. https://nodejs.org adresinden Node.js'in **LTS** sürümünü indirip kur.
2. Komut İstemi'ni (Windows) ya da Terminal'i (Mac) aç ve şunu yaz:
   ```
   npm install -g firebase-tools
   ```

## 2. Dosyaları indir
GitHub'da https://github.com/leventsanlils-png/ak-l-ve-zeka-oyunlar- sayfasında
**Code → Download ZIP** ile indir ve zip'i aç. İçindeki `zeka-oyunlari` klasörü yüklenecek klasördür.

## 3. Giriş yap ve yükle
Komut İstemi'nde `zeka-oyunlari` klasörüne geç (örnek: `cd Downloads\ak-l-ve-zeka-oyunlar--main\zeka-oyunlari`) ve sırayla yaz:
```
firebase login
firebase deploy --only hosting
```
`firebase login` tarayıcıyı açar; leventsanli.ls@gmail.com hesabınla giriş yap.
Yükleme bitince ekranda `Hosting URL: https://inegol-zeka-oyunlari.web.app` yazar.

## Güncelleme
Her yeni sürümde 2. ve 3. adımı tekrarla (`firebase login` bir kez yeterli).

## Not
- GitHub adresi de çalışmaya devam eder: https://leventsanlils-png.github.io/ak-l-ve-zeka-oyunlar-/
- Firebase adresi Firebase girişleri için otomatik olarak yetkilidir, ek ayar gerekmez.
- `firebase deploy` (sonunda `--only hosting` olmadan) yazarsan `firestore.rules` dosyasındaki
  güvenlik kuralları da yeniden yüklenir; dosya şu an konsolda yayınlanan kurallarla aynıdır.
