import 'package:firebase_auth/firebase_auth.dart';

import '../../../shared/result.dart';

abstract class AuthRepository {
  Future<Result<UserCredential>> signInAnonymously();
}

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({FirebaseAuth? auth}) : _auth = auth ?? FirebaseAuth.instance;

  final FirebaseAuth _auth;

  @override
  Future<Result<UserCredential>> signInAnonymously() async {
    try {
      final credential = await _auth.signInAnonymously();
      return Success(credential);
    } on FirebaseAuthException catch (e) {
      return Failure(e.message ?? 'Auth failed');
    } catch (e) {
      return Failure('Unexpected error: $e');
    }
  }
}
