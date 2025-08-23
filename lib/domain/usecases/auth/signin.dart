import 'package:dartz/dartz.dart';
import 'package:feelify/core/usecase/usecase.dart';
import 'package:feelify/data/models/auth/signin_user_req.dart';
import 'package:feelify/domain/repository/auth/auth.dart';
import 'package:feelify/service_locator.dart';

class SigninUseCase implements UseCase<Either, SigninUserReq> {
  @override
  Future<Either> call({SigninUserReq? params}) async {
    return sl<AuthRepository>().signin(params!);
  }
}
