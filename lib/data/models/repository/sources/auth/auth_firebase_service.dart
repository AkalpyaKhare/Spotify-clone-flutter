import 'package:firebase_auth/firebase_auth.dart';
import 'package:spotify_clone/data/models/repository/sources/auth/create_user_req.dart';

abstract class AuthFirebaseService {
  Future<void> signup(CreateUserReq createUserReq);

  Future<void> signin({required String email, required String password});
}

class AuthFirebaseServiceImpl implements AuthFirebaseService {
  @override
  Future<void> signup(CreateUserReq createUserReq) async {
    final credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
          email: createUserReq.email.trim(),
          password: createUserReq.password,
        );
    await credential.user?.updateDisplayName(createUserReq.username.trim());
  }

  @override
  Future<void> signin({required String email, required String password}) async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }
}
