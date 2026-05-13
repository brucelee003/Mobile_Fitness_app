import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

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
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBM0HgbClofrtAUXDhRV5hS8iMo-LbUQIM',
    appId: '1:996924694621:web:969ce82a518a0462e9edb4',
    messagingSenderId: '996924694621',
    projectId: 'fitness-app-ffb10',
    authDomain: 'fitness-app-ffb10.firebaseapp.com',
    storageBucket: 'fitness-app-ffb10.firebasestorage.app',
    databaseURL: 'https://fitness-app-ffb10-default-rtdb.firebaseio.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBM0HgbClofrtAUXDhRV5hS8iMo-LbUQIM',
    appId: '1:996924694621:android:your_android_appid_here', // Update this from your new google-services.json
    messagingSenderId: '996924694621',
    projectId: 'fitness-app-ffb10',
    storageBucket: 'fitness-app-ffb10.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBM0HgbClofrtAUXDhRV5hS8iMo-LbUQIM',
    appId: '1:996924694621:ios:your_ios_appid_here', // Update this from your new GoogleService-Info.plist
    messagingSenderId: '996924694621',
    projectId: 'fitness-app-ffb10',
    storageBucket: 'fitness-app-ffb10.firebasestorage.app',
    iosBundleId: 'mobile.fitness.app',
  );
}
