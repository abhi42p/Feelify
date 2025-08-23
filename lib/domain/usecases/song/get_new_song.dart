import 'package:dartz/dartz.dart';
import 'package:feelify/core/usecase/usecase.dart';
import 'package:feelify/data/repository/song/song_repository_impl.dart';
import 'package:feelify/service_locator.dart';

class GetNewSongUseCase implements UseCase<Either, dynamic> {
  @override
  Future<Either> call({params}) async {
    return await sl<SongRepositoryImpl>().getNewSong();
  }
}
