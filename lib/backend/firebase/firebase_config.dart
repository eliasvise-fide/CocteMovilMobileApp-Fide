import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCuNKgq6iUN4g_7ECnrQvEz2zjwy5cSne0",
            authDomain: "cocte-movil.firebaseapp.com",
            projectId: "cocte-movil",
            storageBucket: "cocte-movil.firebasestorage.app",
            messagingSenderId: "352524187060",
            appId: "1:352524187060:web:dff43e11b50438f67d6ee1",
            measurementId: "G-ZQCK9LESMH"));
  } else {
    await Firebase.initializeApp();
  }
}
