import 'package:dartz/dartz.dart';
import 'package:feelify/core/usecase/usecase.dart';
import 'package:feelify/domain/repository/auth/auth.dart';
import 'package:feelify/service_locator.dart';

class GetUserUseCase implements UseCase<Either, dynamic> {
  @override
  Future<Either> call({params}) async {
    return await sl<AuthRepository>().getUser();
  }
}
