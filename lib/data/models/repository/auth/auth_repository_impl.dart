import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:spotify_clone/data/models/auth/create_user_req.dart';
import 'package:spotify_clone/data/models/auth/signin_req.dart';
import 'package:spotify_clone/data/sources/auth/auth_firebase_service.dart';
import 'package:spotify_clone/domain/entities/repository/auth.dart';
import 'package:spotify_clone/service_locator.dart';

class AuthRepositoryImpl extends AuthRepository {

    @override 
    Future<void> signin(){
      throw UnimplementedError();

    }


    @override
    Future<Either> signup(CreateUserReq createUserReq) async {
      await s1<AuthFirebaseService>().signup(createUserReq);
      return const Right(null);

     
    }
    
} 