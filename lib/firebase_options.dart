import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    throw UnsupportedError(
      'Firebase is only configured for web in this portfolio. '
      'Run it with flutter run -d chrome.',
    );
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyD4gFHOOyBQh3_cxhueYBy8BoDEvRw6G9Y',
    authDomain: 'haroon-portfolio-99698.firebaseapp.com',
    projectId: 'haroon-portfolio-99698',
    storageBucket: 'haroon-portfolio-99698.firebasestorage.app',
    messagingSenderId: '715945631757',
    appId: '1:715945631757:web:016c573b0174fa0ff6f544',
    measurementId: 'G-DMZRZRHL9J',
  );
}
