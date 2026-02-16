import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../events/event_provider.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider({FirebaseAuth? firebaseAuth})
      : auth = firebaseAuth ?? FirebaseAuth.instance;

  final FirebaseAuth auth;
  final GoogleSignIn googleSignIn = GoogleSignIn();

  User? get currentUser => auth.currentUser;

  bool isLoading = false;
  String? errorMessages;
  String? get errorMessage => errorMessages;

  Stream<User?> get authStateChanges => auth.authStateChanges();

  void bindEvents(EventProvider eventProvider) {
    eventProvider.setUserId(currentUser?.uid);
    auth.authStateChanges().listen((user) {
      eventProvider.setUserId(user?.uid);
    });
  }

  Future<UserCredential?> signUpWithEmailPassword({
    required String email,
    required String password,
  }) async {
    return guard(() async {
      return await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    });
  }

  Future<UserCredential?> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    return guard(() async {
      return await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    });
  }

  Future<UserCredential?> signInWithGoogle() async {
    setLoading(true);
    errorMessages = null;

    try {
      await googleSignIn.signOut();

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        errorMessages = 'Sign in cancelled';
        setLoading(false);
        notifyListeners();
        return null;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final result = await auth.signInWithCredential(credential);
      setLoading(false);
      notifyListeners();
      return result;
    } on FirebaseAuthException catch (e) {
      errorMessages = firebaseMessage(e);
      setLoading(false);
      notifyListeners();
      await googleSignIn.signOut();
      return null;
    } catch (e) {
      errorMessages = 'Something went wrong: ${e.toString()}';
      setLoading(false);
      notifyListeners();
      await googleSignIn.signOut();
      return null;
    }
  }

  Future<void> signOut() async {
    try {
      await googleSignIn.signOut();
    } catch (_) {}
    await auth.signOut();
    notifyListeners();
  }

  Future<T?> guard<T>(Future<T> Function() action) async {
    setLoading(true);
    errorMessages = null;

    try {
      final result = await action();
      notifyListeners();
      return result;
    } on FirebaseAuthException catch (e) {
      errorMessages = firebaseMessage(e);
      notifyListeners();
      return null;
    } catch (_) {
      errorMessages = 'Something went wrong';
      notifyListeners();
      return null;
    } finally {
      setLoading(false);
    }
  }

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  String firebaseMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'Invalid email address';
      case 'user-disabled':
        return 'This user is disabled';
      case 'user-not-found':
        return 'No user found for this email';
      case 'wrong-password':
        return 'Wrong password';
      case 'email-already-in-use':
        return 'Email already in use';
      case 'weak-password':
        return 'Password is too weak';
      default:
        return e.message ?? 'Authentication error';
    }
  }

  String get displayName {
    final user = currentUser;
    final name = user?.displayName;
    if (name != null && name.trim().isNotEmpty) return name;
    return user?.email ?? '';
  }

  Future<void> updateDisplayName(String name) async {
    final user = currentUser;
    if (user == null) return;
    await user.updateDisplayName(name);
    await user.reload();
    notifyListeners();
  }
}
