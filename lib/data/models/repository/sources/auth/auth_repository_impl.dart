import 'package:spotify_clone/data/models/repository/sources/auth/auth_firebase_service.dart';
import 'package:spotify_clone/data/models/repository/sources/auth/create_user_req.dart';
import 'package:spotify_clone/domain/entities/repository/auth.dart';

/// Connects the app's authentication repository to Firebase Authentication.
class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._firebaseService);

  final AuthFirebaseService _firebaseService;

  @override
  Future<void> signup(CreateUserReq request) async {
    await _firebaseService.signup(request);
  }

  @override
  Future<void> signin({required String email, required String password}) async {
    await _firebaseService.signin(email: email, password: password);
  }
}
