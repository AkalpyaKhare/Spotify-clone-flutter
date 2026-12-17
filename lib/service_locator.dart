import 'package:get_it/get_it.dart';
import 'package:spotify_clone/data/models/repository/auth/auth_repository_impl.dart';
import 'package:spotify_clone/data/sources/auth/auth_firebase_service.dart';
import 'package:spotify_clone/domain/entities/repository/auth.dart';
import 'package:spotify_clone/domain/entities/repository/usecases/auth/signup.dart';

final s1=GetIt.instance;

Future<void> initializeDependencies() async{
  
  s1.registerSingleton<AuthFirebaseService>(
    AuthFirebaseServiceImpl()
  );

    s1.registerSingleton<AuthRepository>(
    AuthRepositoryImpl()
  );


    s1.registerSingleton<SignupUsecase>(
     SignupUsecase()
  );

}
