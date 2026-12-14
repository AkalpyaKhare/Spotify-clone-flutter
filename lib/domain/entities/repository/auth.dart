import 'package:spotify_clone/data/models/repository/sources/auth/create_user_req.dart';

abstract class AuthRepository {
  Future<void> signup(CreateUserReq request);

  Future<void> signin({required String email, required String password});
}
