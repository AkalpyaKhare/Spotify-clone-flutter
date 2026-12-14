import 'package:get_it/get_it.dart';
import 'package:spotify_clone/core/usecase/auth/signup.dart';
import 'package:spotify_clone/core/usecase/auth/signin.dart';
import 'package:spotify_clone/data/models/repository/sources/auth/auth_firebase_service.dart';
import 'package:spotify_clone/data/models/repository/sources/auth/auth_repository_impl.dart';
import 'package:spotify_clone/domain/entities/repository/auth.dart';

final s1 = GetIt.instance;

void setupServiceLocator() {
  if (s1.isRegistered<AuthRepository>()) return;

  s1.registerLazySingleton<AuthFirebaseService>(AuthFirebaseServiceImpl.new);
  s1.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(s1<AuthFirebaseService>()),
  );
  s1.registerLazySingleton<SignupUseCase>(
    () => SignupUseCase(s1<AuthRepository>()),
  );
  s1.registerLazySingleton<SigninUseCase>(
    () => SigninUseCase(s1<AuthRepository>()),
  );
}
