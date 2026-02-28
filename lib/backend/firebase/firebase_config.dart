import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBk4eQa6HcVooUueX5jyMOqUFaFAFqvPzU",
            authDomain: "taxi-oiup3y.firebaseapp.com",
            projectId: "taxi-oiup3y",
            storageBucket: "taxi-oiup3y.firebasestorage.app",
            messagingSenderId: "108517603036",
            appId: "1:108517603036:web:84b4d5117abd7c7e9fa619",
            measurementId: "G-4MZCW1FQ96"));
  } else {
    await Firebase.initializeApp();
  }
}
