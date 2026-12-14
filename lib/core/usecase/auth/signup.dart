import 'package:spotify_clone/core/usecase/usecase.dart';
import 'package:spotify_clone/data/models/repository/sources/auth/create_user_req.dart';
import 'package:spotify_clone/domain/entities/repository/auth.dart';

class SignupUseCase extends UseCase<void, CreateUserReq> {
  SignupUseCase(this._authRepository);

  final AuthRepository _authRepository;

  @override
  Future<void> call(CreateUserReq request) {
    return _authRepository.signup(request);
  }
}
