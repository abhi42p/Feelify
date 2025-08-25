import 'package:dartz/dartz.dart';
import 'package:feelify/core/usecase/usecase.dart';
import 'package:feelify/domain/repository/song/song.dart';
import 'package:feelify/service_locator.dart';

class AddOrRemoveFavSongUseCase implements UseCase<Either, String> {
  @override
  Future<Either> call({String? params}) async {
    return await sl<SongRepository>().addOrRemoveFav(params!);
  }
}
