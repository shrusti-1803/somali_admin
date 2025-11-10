import 'package:firebase_core/firebase_core.dart';

class InitService {
  Future onInit() async {
    await Firebase.initializeApp(
      options: FirebaseOptions(
        apiKey: "AIzaSyCjPCTPPgp2gkpONmshlnB5jGkCBFpK9mo",
        appId: "1:843225677708:web:7785bc41a6042c9569e0a9",
        messagingSenderId: "843225677708",
        projectId: "somalipolls-34548",
        storageBucket: 'somalipolls-34548.firebasestorage.app',
      ),
    );
  }
}
