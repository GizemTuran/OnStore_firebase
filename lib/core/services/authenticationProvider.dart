import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthenticationProvider {
  final FirebaseAuth firebaseAuth;

  AuthenticationProvider(this.firebaseAuth);

  /// GoogleSignIn yalnızca bir kez başlatılabilir.
  static Future<void>? _googleInit;

  /// Başlatma başarısız olursa sonraki denemede yeniden yapılır.
  static Future<void> _initGoogle() => _googleInit ??=
          GoogleSignIn.instance.initialize().onError((error, stack) {
        _googleInit = null;
        Error.throwWithStackTrace(error!, stack);
      });

  Stream<User?> get authState => firebaseAuth.idTokenChanges();

  Future<String> signUp(
      {required String email, required String password}) async {
    try {
      await firebaseAuth.createUserWithEmailAndPassword(
          email: email, password: password);
      return "Signed up!";
    } on FirebaseAuthException catch (e) {
      return e.message ?? e.code;
    }
  }

  //SIGN IN METHOD
  Future<String> signIn(
      {required String email, required String password}) async {
    try {
      await firebaseAuth.signInWithEmailAndPassword(
          email: email, password: password);
      return "Success";
    } on FirebaseAuthException catch (e) {
      return e.message ?? e.code;
    }
  }

  /// Google hesabıyla giriş yapar; hesap yoksa Firebase oluşturur.
  Future<String> signInWithGoogle() async {
    try {
      await _initGoogle();
      if (!GoogleSignIn.instance.supportsAuthenticate()) {
        return "Google sign-in is not supported on this platform";
      }
      final account = await GoogleSignIn.instance.authenticate();
      await firebaseAuth.signInWithCredential(GoogleAuthProvider.credential(
          idToken: account.authentication.idToken));
      return "Success";
    } on GoogleSignInException catch (e) {
      debugPrint("Google sign-in: ${e.code} ${e.description}");
      // Android, yapılandırma hatalarını da "canceled" olarak bildirebiliyor;
      // bu yüzden iptal de sessizce geçilmiyor.
      return e.code == GoogleSignInExceptionCode.canceled
          ? "Google sign-in was cancelled"
          : "Google sign-in failed: ${e.description ?? e.code.name}";
    } on FirebaseAuthException catch (e) {
      return e.message ?? e.code;
    } catch (e) {
      // Ör. eklenti yüklü değilse PlatformException gelir.
      debugPrint("Google sign-in: $e");
      return "Google sign-in failed";
    }
  }

  //SIGN OUT METHOD
  Future<void> signOut() async {
    // Sonraki girişte hesap seçici yeniden açılsın.
    try {
      await _initGoogle();
      await GoogleSignIn.instance.signOut();
    } catch (e) {
      debugPrint("Google sign-out: $e");
    }
    await firebaseAuth.signOut();
  }
}
