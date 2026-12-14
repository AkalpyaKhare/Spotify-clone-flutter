import 'package:spotify_clone/core/usecase/usecase.dart';
import 'package:spotify_clone/data/models/repository/sources/auth/signin_req.dart';
import 'package:spotify_clone/domain/entities/repository/auth.dart';

class SigninUseCase extends UseCase<void, SigninReq> {
  SigninUseCase(this._authRepository);

  final AuthRepository _authRepository;

  @override
  Future<void> call(SigninReq request) {
    return _authRepository.signin(
      email: request.email,
      password: request.password,
    );
  }
}
