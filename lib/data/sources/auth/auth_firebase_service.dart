import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:spotify_clone/data/models/auth/create_user_req.dart';

abstract class AuthFirebaseService {
  Future<void> signup(CreateUserReq CreateUserReq);

  Future<void> signin();
}

class AuthFirebaseServiceImpl extends AuthFirebaseService {
  
  @override
  Future<void> signin(){
    throw UnimplementedError();
  }

  @override
  Future<Either> signup(CreateUserReq CreateUserReq) async  {

    try{
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: CreateUserReq.email,
        password: CreateUserReq.password,
      ); 

      return const Right('signup successful');
    }on FirebaseAuthException catch (e) {
      String message = '';

      if(e.code =='weak-password'){
        message = 'The password provided is too weak.';
      }else if(e.code == 'email-already-in-use'){
      message = 'The account already exists for that email.';
      }else{
        message = 'An error occurred. Please try again.';
 }
      return left(message);

    }
}
}
