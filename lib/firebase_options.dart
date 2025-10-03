import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAppPCbbLNMNfEj2Y6a0U77or7fQ4-Dq-8',
    appId: '1:119155552089:web:25496e8af6200b0e512648',
    messagingSenderId: '119155552089',
    projectId: 'currency-converter-6478e',
    authDomain: 'currency-converter-6478e.firebaseapp.com',
    storageBucket: 'currency-converter-6478e.firebasestorage.app',
    measurementId: 'G-KD8GM6L3KC',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDt_37sbE-n8k60Ie2AbsJp71Z8kx4z_Hw',
    appId: '1:119155552089:android:f1ed2541245e1ede512648',
    messagingSenderId: '119155552089',
    projectId: 'currency-converter-6478e',
    storageBucket: 'currency-converter-6478e.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCGmESXTxSpoBDCCX4qRgVEbaIbMxMTT08',
    appId: '1:119155552089:ios:45dab845da5b282b512648',
    messagingSenderId: '119155552089',
    projectId: 'currency-converter-6478e',
    storageBucket: 'currency-converter-6478e.firebasestorage.app',
    iosBundleId: 'com.example.currencyConverter',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCGmESXTxSpoBDCCX4qRgVEbaIbMxMTT08',
    appId: '1:119155552089:ios:45dab845da5b282b512648',
    messagingSenderId: '119155552089',
    projectId: 'currency-converter-6478e',
    storageBucket: 'currency-converter-6478e.firebasestorage.app',
    iosBundleId: 'com.example.currencyConverter',
  );
}
