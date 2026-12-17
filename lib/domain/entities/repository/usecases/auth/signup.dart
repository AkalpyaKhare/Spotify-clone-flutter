import 'package:dartz/dartz.dart';
import 'package:flutter/widgets.dart';
import 'package:spotify_clone/core/usecase/usecase.dart';
import 'package:spotify_clone/data/models/auth/create_user_req.dart';
import 'package:spotify_clone/domain/entities/repository/auth.dart';
import 'package:spotify_clone/service_locator.dart';

class SignupUsecase implements UseCase<Either, CreateUserReq> {


   @override
   Future<Either> call(CreateUserReq params, {required CreateUserReq params}) async {
     return s1<AuthRepository>().signup(params);
   }
}
