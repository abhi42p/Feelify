import 'package:dartz/dartz.dart';
import 'package:feelify/core/usecase/usecase.dart';
import 'package:feelify/data/models/auth/create_user_req.dart';
import 'package:feelify/domain/repository/auth/auth.dart';
import 'package:feelify/service_locator.dart';

class SignupUseCase implements UseCase<Either, CreateUserReq> {
  @override
  Future<Either> call({CreateUserReq? params}) async {
    return sl<AuthRepository>().signup(params!);
  }
}
