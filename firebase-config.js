/*
  İnegöl Akıl ve Zekâ Oyunları – Firebase bağlantı ayarı

  Firebase projeni açtıktan sonra (FIREBASE-KURULUM.md, 3. adım) Firebase'in verdiği
  "firebaseConfig" bilgilerini aşağıya yapıştır. Örnek:

  window.FIREBASE_CONFIG = {
    apiKey: "AIza...",
    authDomain: "inegol-zeka.firebaseapp.com",
    projectId: "inegol-zeka",
    storageBucket: "inegol-zeka.appspot.com",
    messagingSenderId: "1234567890",
    appId: "1:1234567890:web:abc123"
  };

  Bu bilgiler gizli değildir; güvenliği firestore.rules dosyasındaki kurallar sağlar.
  Boş (null) kaldığı sürece uygulama "yerel mod"da çalışır: hesaplar yalnızca o cihazda saklanır.
*/
window.FIREBASE_CONFIG = null;
