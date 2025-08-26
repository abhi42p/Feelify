import 'package:dartz/dartz.dart';
import 'package:feelify/core/usecase/usecase.dart';
import 'package:feelify/domain/repository/song/song.dart';
import 'package:feelify/service_locator.dart';

class GetFavSongUseCase implements UseCase<Either, dynamic> {
  @override
  Future<Either> call({params}) async {
    return await sl<SongRepository>().getUserFavSong();
  }
}
