import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return const FirebaseOptions(
      apiKey: 'AIzaSyBEZe6GWfpoVzK90Fi5_0Msq2bDeW49Ij0',
      authDomain: 'remidi-20bac.firebaseapp.com',
      projectId: 'remidi-20bac',
      storageBucket: 'remidi-20bac.firebasestorage.app',
      messagingSenderId: '4259759076',
      appId: '1:4259759076:web:65917a00aa0c249433bdf1',
    );
  }
}